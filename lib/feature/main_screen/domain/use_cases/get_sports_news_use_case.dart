import '../entities/news_article.dart';
import '../repositories/news_repository.dart';

class GetSportsNewsUseCase {
  final NewsRepository repository;

  GetSportsNewsUseCase(this.repository);

  Future<List<NewsArticle>> call() {
    return repository.getSportsNews();
  }
}
