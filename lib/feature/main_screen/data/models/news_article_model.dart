import '../../domain/entities/news_article.dart';

class NewsArticleModel extends NewsArticle {
  const NewsArticleModel({
    super.sourceName,
    super.author,
    required super.title,
    super.description,
    required super.url,
    super.imageUrl,
    super.publishedAt,
    super.content,
  });

  factory NewsArticleModel.fromJson(Map<String, dynamic> json) {
    final source = json['source'];

    return NewsArticleModel(
      sourceName: source is Map<String, dynamic>
          ? source['name'] as String?
          : null,
      author: json['author'] as String?,
      title: json['title'] as String? ?? '',
      description: json['description'] as String?,
      url: json['url'] as String? ?? '',
      imageUrl: json['urlToImage'] as String?,
      publishedAt: DateTime.tryParse(json['publishedAt'] as String? ?? ''),
      content: json['content'] as String?,
    );
  }
}
