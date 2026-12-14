import '../entities/news_article.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> getAllNews();

  Future<List<NewsArticle>> getSportsNews();

  Future<List<NewsArticle>> getBitcoinNews();

  Future<List<NewsArticle>> getEntertainmentNews();

  Future<List<NewsArticle>> getBusinessNews();
}
