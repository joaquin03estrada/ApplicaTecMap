
class NewsModel {
  final String title;
  final String imageUrl;
  final String content;

  NewsModel({
    required this.title,
    required this.imageUrl,
    required this.content,
  });

  factory NewsModel.fromJson(Map<String, dynamic> json) {
    return NewsModel(
      title: json['title'] is String ? json['title'] : 'Sin título',
      imageUrl: json['imageUrl'] is String ? json['imageUrl'] : '',
      content: json['content'] is String
          ? json['content']
          : 'Sin contenido.',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'title': title,
      'imageUrl': imageUrl,
      'content': content,
    };
  }
}
