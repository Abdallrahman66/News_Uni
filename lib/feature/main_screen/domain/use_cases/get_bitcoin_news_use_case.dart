import '../entities/news_article.dart';
import '../repositories/news_repository.dart';

class GetBitcoinNewsUseCase {
  final NewsRepository _repository;

  const GetBitcoinNewsUseCase(this._repository);

  Future<List<NewsArticle>> call() {
    return _repository.getBitcoinNews();
  }
}
