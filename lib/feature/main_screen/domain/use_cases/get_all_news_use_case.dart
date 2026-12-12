import '../entities/news_article.dart';
import '../repositories/news_repository.dart';


class GetAllNewsUseCase {
  final NewsRepository repository;

  GetAllNewsUseCase(this.repository);

  Future<List<NewsArticle>> call() {
    return repository.getAllNews();
  }
}
