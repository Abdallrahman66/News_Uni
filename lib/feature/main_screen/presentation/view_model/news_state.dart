import 'package:equatable/equatable.dart';

import '../../domain/entities/news_article.dart';

enum NewsStatus { initial, loading, success, failure }

class NewsSectionState extends Equatable {
  final NewsStatus status;
  final List<NewsArticle> articles;
  final String? errorMessage;

  const NewsSectionState({
    this.status = NewsStatus.initial,
    this.articles = const [],
    this.errorMessage,
  });

  NewsSectionState copyWith({
    NewsStatus? status,
    List<NewsArticle>? articles,
    String? errorMessage,
  }) {
    return NewsSectionState(
      status: status ?? this.status,
      articles: articles ?? this.articles,
      errorMessage: errorMessage,
    );
  }

  @override
  List<Object?> get props => [status, articles, errorMessage];
}

class NewsState extends Equatable {
  final NewsSectionState allNews;
  final NewsSectionState sports;
  final NewsSectionState bitcoin;
  final NewsSectionState entertainment;
  final NewsSectionState business;

  const NewsState({
    this.allNews = const NewsSectionState(),
    this.sports = const NewsSectionState(),
    this.bitcoin = const NewsSectionState(),
    this.entertainment = const NewsSectionState(),
    this.business = const NewsSectionState(),
  });

  NewsState copyWith({
    NewsSectionState? allNews,
    NewsSectionState? sports,
    NewsSectionState? bitcoin,
    NewsSectionState? entertainment,
    NewsSectionState? business,
  }) {
    return NewsState(
      allNews: allNews ?? this.allNews,
      sports: sports ?? this.sports,
      bitcoin: bitcoin ?? this.bitcoin,
      entertainment: entertainment ?? this.entertainment,
      business: business ?? this.business,
    );
  }

  @override
  List<Object?> get props => [
    allNews,
    sports,
    bitcoin,
    entertainment,
    business,
  ];
}
