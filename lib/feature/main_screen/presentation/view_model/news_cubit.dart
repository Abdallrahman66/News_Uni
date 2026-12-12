import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:news_uni/core/errors/app_error_handler.dart';
import 'package:news_uni/core/errors/app_exception.dart';

import '../../domain/entities/news_article.dart';
import '../../domain/use_cases/get_all_news_use_case.dart';
import '../../domain/use_cases/get_sports_news_use_case.dart';
import '../../domain/use_cases/get_bitcoin_news_use_case.dart';
import '../../domain/use_cases/get_entertainment_news_use_case.dart';
import '../../domain/use_cases/get_busniess_news_use_case.dart';

import 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final GetAllNewsUseCase getAllNewsUseCase;
  final GetSportsNewsUseCase getSportsNewsUseCase;
  final GetBitcoinNewsUseCase getBitcoinNewsUseCase;
  final GetEntertainmentNewsUseCase getEntertainmentNewsUseCase;
  final GetBusinessNewsUseCase getBusinessNewsUseCase;

  NewsCubit({
    required this.getAllNewsUseCase,
    required this.getSportsNewsUseCase,
    required this.getBitcoinNewsUseCase,
    required this.getEntertainmentNewsUseCase,
    required this.getBusinessNewsUseCase,
  }) : super(const NewsState());

  Future<void> loadAllNews() {
    return _loadNews(
      currentSection: state.allNews,
      fetchNews: getAllNewsUseCase.call,
      updateState: (section) {
        emit(state.copyWith(allNews: section));
      },
    );
  }

  Future<void> loadSportsNews() {
    return _loadNews(
      currentSection: state.sports,
      fetchNews: getSportsNewsUseCase.call,
      updateState: (section) {
        emit(state.copyWith(sports: section));
      },
    );
  }

  Future<void> loadBitcoinNews() {
    return _loadNews(
      currentSection: state.bitcoin,
      fetchNews: getBitcoinNewsUseCase.call,
      updateState: (section) {
        emit(state.copyWith(bitcoin: section));
      },
    );
  }

  Future<void> loadEntertainmentNews() {
    return _loadNews(
      currentSection: state.entertainment,
      fetchNews: getEntertainmentNewsUseCase.call,
      updateState: (section) {
        emit(state.copyWith(entertainment: section));
      },
    );
  }

  Future<void> loadBusinessNews() {
    return _loadNews(
      currentSection: state.business,
      fetchNews: getBusinessNewsUseCase.call,
      updateState: (section) {
        emit(state.copyWith(business: section));
      },
    );
  }

  Future<void> _loadNews({
    required NewsSectionState currentSection,
    required Future<List<NewsArticle>> Function() fetchNews,
    required void Function(NewsSectionState) updateState,
  }) async {
    updateState(
      currentSection.copyWith(
        status: NewsStatus.loading,
        errorMessage: null,
      ),
    );

    try {
      final articles = await fetchNews();

      updateState(
        NewsSectionState(
          status: NewsStatus.success,
          articles: articles,
        ),
      );
    } catch (error) {
      try {
        ErrorHandler.handle(error);
      } on AppException catch (exception) {
        updateState(
          NewsSectionState(
            status: NewsStatus.failure,
            errorMessage: exception.message,
          ),
        );
      }
    }
  }
}
