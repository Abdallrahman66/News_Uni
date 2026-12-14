import 'news_article_model.dart';

class NewsApiResponseModel {
  final String status;
  final int totalResults;
  final List<NewsArticleModel> articles;

  const NewsApiResponseModel({
    required this.status,
    required this.totalResults,
    required this.articles,
  });

  factory NewsApiResponseModel.fromJson(Map<String, dynamic> json) {
    final articlesJson = json['articles'] as List<dynamic>? ?? [];

    return NewsApiResponseModel(
      status: json['status'] as String? ?? '',
      totalResults: json['totalResults'] as int? ?? 0,
      articles: articlesJson
          .whereType<Map<String, dynamic>>()
          .map(NewsArticleModel.fromJson)
          .toList(),
    );
  }
}
