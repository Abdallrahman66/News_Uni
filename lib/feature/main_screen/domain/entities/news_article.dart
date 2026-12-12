class NewsArticle {
  final String? sourceName;
  final String? author;
  final String title;
  final String? description;
  final String url;
  final String? imageUrl;
  final DateTime? publishedAt;
  final String? content;

  const NewsArticle({
    this.sourceName,
    this.author,
    required this.title,
    this.description,
    required this.url,
    this.imageUrl,
    this.publishedAt,
    this.content,
  });
}
