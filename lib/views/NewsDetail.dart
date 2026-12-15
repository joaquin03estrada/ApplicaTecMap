
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';

class NewsDetail extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String content;

  const NewsDetail({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.content,
  });

  String? _extractEmbeddedPdfUrl(String html) {
    final RegExp iframeRegex = RegExp(
      r'<iframe[^>]+src="([^"]+)"',
      caseSensitive: false,
    );
    final match = iframeRegex.firstMatch(html);

    if (match != null) {
      final String srcAttribute = match.group(1)!;
      final RegExp pdfRegex = RegExp(
        r'(https?://[^\s"<>&#]+?\.pdf)',
        caseSensitive: false,
      );
      final pdfMatch = pdfRegex.firstMatch(srcAttribute);
      return pdfMatch?.group(0);
    }

    return null;
  }

  Future<void> _openUrl(String? url) async {
    if (url == null) return;

    final Uri? uri = Uri.tryParse(url);
    if (uri == null) return;

    try {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error al abrir el enlace: $e');
    }
  }

  Widget _buildNewsImage(
    String url, {
    double? width,
    double? height,
    BoxFit fit = BoxFit.cover,
  }) {
    if (kIsWeb) {
      return Image.network(
        url,
        width: width,
        height: height,
        fit: fit,
        webHtmlElementStrategy: WebHtmlElementStrategy.fallback,
        errorBuilder: (context, error, stackTrace) =>
            _imageError(height: height),
      );
    }

    return CachedNetworkImage(
      imageUrl: url,
      width: width,
      height: height,
      fit: fit,
      placeholder: (context, imageUrl) => Container(
        width: width,
        height: height,
        color: Colors.grey[200],
        child: const Center(child: CircularProgressIndicator()),
      ),
      errorWidget: (context, imageUrl, error) =>
          _imageError(height: height),
    );
  }

  Widget _imageError({double? height}) {
    return Container(
      height: height,
      color: Colors.grey[300],
      padding: const EdgeInsets.all(16),
      child: const Center(
        child: Icon(
          Icons.image_not_supported,
          size: 50,
          color: Colors.grey,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final String? embeddedPdfUrl = _extractEmbeddedPdfUrl(content);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Detalle de Noticia'),
        backgroundColor: const Color(0xFF1A365D),
        foregroundColor: Colors.white,
      ),
      body: SafeArea(
        top: false,
        bottom: true,
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildNewsImage(
                imageUrl,
                width: double.infinity,
                height: 250,
              ),
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A365D),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Html(
                      data: content,
                      onLinkTap: (url, attributes, element) {
                        _openUrl(url);
                      },
                      extensions: [
                        TagExtension(
                          tagsToExtend: {"img"},
                          builder: (extensionContext) {
                            final String? embeddedImageUrl =
                                extensionContext.attributes['src'];

                            if (embeddedImageUrl == null ||
                                embeddedImageUrl.isEmpty) {
                              return const SizedBox.shrink();
                            }

                            final double screenWidth =
                                MediaQuery.of(context).size.width - 32;

                            return Container(
                              width: screenWidth,
                              margin: const EdgeInsets.symmetric(
                                vertical: 16.0,
                              ),
                              child: _buildNewsImage(
                                embeddedImageUrl,
                                width: screenWidth,
                                fit: BoxFit.contain,
                              ),
                            );
                          },
                        ),
                      ],
                      style: {
                        "body": Style(
                          fontSize: FontSize(16.0),
                          color: Colors.black87,
                          margin: Margins.zero,
                          padding: HtmlPaddings.zero,
                        ),
                        "p": Style(
                          lineHeight: LineHeight(1.5),
                          textAlign: TextAlign.justify,
                        ),
                        "li": Style(
                          lineHeight: LineHeight(1.5),
                          margin: Margins.only(bottom: 8.0),
                        ),
                        "figure": Style(
                          margin: Margins.zero,
                          padding: HtmlPaddings.zero,
                          width: Width(100, Unit.percent),
                        ),
                        "a": Style(
                          color: Colors.blue[800],
                          textDecoration: TextDecoration.underline,
                          fontWeight: FontWeight.bold,
                        ),
                      },
                    ),
                    if (embeddedPdfUrl != null) ...[
                      const SizedBox(height: 24),
                      const Divider(color: Colors.grey),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () => _openUrl(embeddedPdfUrl),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1A365D),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(double.infinity, 54),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        icon: const Icon(
                          Icons.picture_as_pdf,
                          color: Colors.redAccent,
                        ),
                        label: const Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Abrir PDF',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 24),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
