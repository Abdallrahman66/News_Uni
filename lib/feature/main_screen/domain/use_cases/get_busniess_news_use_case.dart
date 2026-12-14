import '../entities/news_article.dart';
import '../repositories/news_repository.dart';

class GetBusinessNewsUseCase {
  final NewsRepository _repository;

  const GetBusinessNewsUseCase(this._repository);

  Future<List<NewsArticle>> call() {
    return _repository.getBusinessNews();
  }
}
