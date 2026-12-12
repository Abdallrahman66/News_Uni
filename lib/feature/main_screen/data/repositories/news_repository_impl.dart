import 'package:news_uni/core/errors/safe_call.dart';

import '../../domain/entities/news_article.dart';
import '../../domain/repositories/news_repository.dart';
import '../data_sources/news_remote_data_source.dart';

class NewsRepositoryImpl implements NewsRepository {
  final NewsRemoteDataSource remoteDataSource;

  NewsRepositoryImpl({required this.remoteDataSource});

  @override
  Future<List<NewsArticle>> getAllNews() {
    return safeCall(() => remoteDataSource.getAllNews());
  }

  @override
  Future<List<NewsArticle>> getSportsNews() {
    return safeCall(() => remoteDataSource.getSportsNews());
  }

  @override
  Future<List<NewsArticle>> getBitcoinNews() {
    return safeCall(() => remoteDataSource.getBitcoinNews());
  }

  @override
  Future<List<NewsArticle>> getEntertainmentNews() {
    return safeCall(() => remoteDataSource.getEntertainmentNews());
  }

  @override
  Future<List<NewsArticle>> getBusinessNews() {
    return safeCall(() => remoteDataSource.getBusinessNews());
  }
}
