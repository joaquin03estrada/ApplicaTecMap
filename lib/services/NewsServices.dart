
import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

import '../models/NewsModel.dart';

class NewsService {
  static const String _androidApiUrl =
      'https://culiacan.tecnm.mx/wp-json/wp/v2/posts';

  static const String _webApiUrl =
      'https://applicatec-noticias.l21170360.workers.dev/noticias';

  static const String _cacheKey = 'applicatec_news_cache_v1';

  static const Duration _cacheDuration = Duration(minutes: 15);
  static const Duration _requestTimeout = Duration(seconds: 12);

  static const String _defaultImage =
      'https://picsum.photos/seed/itc/500/300';

  final http.Client _client = http.Client();
  final SharedPreferencesAsync _preferences = SharedPreferencesAsync();

  final Map<String, Future<List<NewsModel>>> _pendingRequests = {};

  Future<List<NewsModel>> getLatestNews({
    String query = '',
    bool forceRefresh = false,
  }) {
    final String search = query.trim();
    final String requestKey = '${search.toLowerCase()}:$forceRefresh';

    final existingRequest = _pendingRequests[requestKey];

    if (existingRequest != null) {
      return existingRequest;
    }

    final Future<List<NewsModel>> request = _loadNews(
      query: search,
      forceRefresh: forceRefresh,
    );

    _pendingRequests[requestKey] = request;

    return request.whenComplete(() {
      _pendingRequests.remove(requestKey);
    });
  }

  Future<List<NewsModel>> _loadNews({
    required String query,
    required bool forceRefresh,
  }) async {
    final bool isGeneralNews = query.isEmpty;
    final _NewsCache? cache = isGeneralNews ? await _readCache() : null;

    if (cache != null && !forceRefresh) {
      final Duration age = DateTime.now().difference(cache.savedAt);

      if (age >= Duration.zero && age < _cacheDuration) {
        return cache.news;
      }
    }

    try {
      final List<NewsModel> news = await _fetchRemoteNews(query);

      if (isGeneralNews) {
        await _saveCache(news);
      }

      return news;
    } catch (e) {
      if (cache != null) {
        log('No se pudo actualizar la información. Usando caché: $e');
        return cache.news;
      }

      rethrow;
    }
  }

  Future<List<NewsModel>> _fetchRemoteNews(String query) async {
    final String baseUrl = kIsWeb ? _webApiUrl : _androidApiUrl;

    final Uri uri = Uri.parse(baseUrl).replace(
      queryParameters: {
        if (!kIsWeb) '_embed': '1',
        if (query.isNotEmpty) 'search': query,
      },
    );

    final http.Response response = await _client.get(
      uri,
      headers: {
        'Accept': 'application/json',
      },
    ).timeout(_requestTimeout);

    if (response.statusCode != 200) {
      throw Exception('Error del servidor: ${response.statusCode}');
    }

    final dynamic decoded = jsonDecode(utf8.decode(response.bodyBytes));

    if (decoded is! List) {
      throw const FormatException('La API no devolvió una lista de noticias.');
    }

    return decoded.map<NewsModel>((dynamic item) {
      if (item is! Map<String, dynamic>) {
        throw const FormatException('Formato de noticia inválido.');
      }

      return _parseWordPressNews(item);
    }).toList();
  }

  NewsModel _parseWordPressNews(Map<String, dynamic> post) {
    String title = 'Sin título';
    String content = 'Sin contenido.';
    String imageUrl = _defaultImage;

    final dynamic titleData = post['title'];
    final dynamic contentData = post['content'];
    final dynamic embedded = post['_embedded'];

    if (titleData is Map && titleData['rendered'] is String) {
      title = titleData['rendered'];
    }

    if (contentData is Map && contentData['rendered'] is String) {
      content = contentData['rendered'];
    }

    if (embedded is Map) {
      final dynamic media = embedded['wp:featuredmedia'];

      if (media is List && media.isNotEmpty && media.first is Map) {
        final dynamic sourceUrl = media.first['source_url'];

        if (sourceUrl is String && sourceUrl.isNotEmpty) {
          imageUrl = sourceUrl;
        }
      }
    }

    return NewsModel(
      title: title,
      imageUrl: imageUrl,
      content: content,
    );
  }

  Future<_NewsCache?> _readCache() async {
    try {
      final String? stored = await _preferences.getString(_cacheKey);

      if (stored == null) return null;

      final dynamic decoded = jsonDecode(stored);

      if (decoded is! Map<String, dynamic>) return null;

      final dynamic savedAt = decoded['savedAt'];
      final dynamic items = decoded['news'];

      if (savedAt is! String || items is! List) return null;

      final DateTime? date = DateTime.tryParse(savedAt);

      if (date == null) return null;

      final List<NewsModel> news = items.map<NewsModel>((dynamic item) {
        if (item is! Map<String, dynamic>) {
          throw const FormatException('Noticia almacenada inválida.');
        }

        return NewsModel.fromJson(item);
      }).toList();

      return _NewsCache(
        savedAt: date,
        news: news,
      );
    } catch (e) {
      log('No se pudo leer la caché de noticias: $e');
      return null;
    }
  }

  Future<void> _saveCache(List<NewsModel> news) async {
    try {
      final String stored = jsonEncode({
        'savedAt': DateTime.now().toIso8601String(),
        'news': news.map((item) => item.toJson()).toList(),
      });

      await _preferences.setString(_cacheKey, stored);
    } catch (e) {
      log('No se pudo guardar la caché de noticias: $e');
    }
  }

  void dispose() {
    _client.close();
  }
}

class _NewsCache {
  final DateTime savedAt;
  final List<NewsModel> news;

  _NewsCache({
    required this.savedAt,
    required this.news,
  });
}
