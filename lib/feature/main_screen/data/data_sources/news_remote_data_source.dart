import 'package:news_uni/feature/main_screen/data/models/news_article_model.dart';


abstract class NewsRemoteDataSource {
  Future<List<NewsArticleModel>> getAllNews();

  Future<List<NewsArticleModel>> getSportsNews();

  Future<List<NewsArticleModel>> getBitcoinNews();

  Future<List<NewsArticleModel>> getEntertainmentNews();

  Future<List<NewsArticleModel>> getBusinessNews();
}
