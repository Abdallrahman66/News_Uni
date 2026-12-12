import '../entities/news_article.dart';
import '../repositories/news_repository.dart';

class GetEntertainmentNewsUseCase {
  final NewsRepository _repository;

  const GetEntertainmentNewsUseCase(this._repository);

  Future<List<NewsArticle>> call() {
    return _repository.getEntertainmentNews();
  }
}


