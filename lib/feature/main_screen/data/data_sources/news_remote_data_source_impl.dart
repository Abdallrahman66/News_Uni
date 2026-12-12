import 'package:dio/dio.dart';

import 'package:news_uni/core/errors/app_exception.dart';
import 'package:news_uni/core/utils/api_constant.dart';
import 'package:news_uni/feature/main_screen/data/models/news_article_model.dart';

import '../models/news_api_response_model.dart';
import 'news_remote_data_source.dart';

class NewsRemoteDataSourceImpl implements NewsRemoteDataSource {
  final Dio dio;

  NewsRemoteDataSourceImpl({required this.dio});

  Future<List<NewsArticleModel>> _fetchArticles({
    required String endpoint,
    required Map<String, dynamic> queryParameters,
  }) async {
    if (ApiConstants.apiKey.isEmpty) {
      throw const ServerException(
        'News API key is missing. Run the app with NEWS_API_KEY.',
      );
    }

    final response = await dio.get(
      endpoint,
      queryParameters: {...queryParameters, 'apiKey': ApiConstants.apiKey},
    );

    final data = response.data;

    if (data is! Map) {
      throw const FormatException('Invalid News API response');
    }

    final json = Map<String, dynamic>.from(data);
    final result = NewsApiResponseModel.fromJson(json);

    if (result.status != 'ok') {
      final message = json['message'] as String?;

      throw ServerException(
        message ?? 'Unable to load news. Please try again.',
      );
    }

    return result.articles;
  }

  @override
  Future<List<NewsArticleModel>> getAllNews() {
    return _fetchArticles(
      endpoint: ApiConstants.everything,
      queryParameters: {
        'q': ApiConstants.allNewsQuery,
        'sortBy': ApiConstants.publishedAt,
        'pageSize': ApiConstants.allNewsPageSize,
      },
    );
  }

  @override
  Future<List<NewsArticleModel>> getSportsNews() {
    return _fetchArticles(
      endpoint: ApiConstants.topHeadlines,
      queryParameters: {'category': ApiConstants.sportsCategory},
    );
  }

  @override
  Future<List<NewsArticleModel>> getBitcoinNews() {
    return _fetchArticles(
      endpoint: ApiConstants.everything,
      queryParameters: {'q': ApiConstants.bitcoinQuery},
    );
  }

  @override
  Future<List<NewsArticleModel>> getEntertainmentNews() {
    return _fetchArticles(
      endpoint: ApiConstants.topHeadlines,
      queryParameters: {'category': ApiConstants.entertainmentCategory},
    );
  }

  @override
  Future<List<NewsArticleModel>> getBusinessNews() {
    return _fetchArticles(
      endpoint: ApiConstants.topHeadlines,
      queryParameters: {'category': ApiConstants.businessCategory},
    );
  }
}
