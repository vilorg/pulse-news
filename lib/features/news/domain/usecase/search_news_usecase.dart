import '../entity/news_article.dart';
import '../repository/news_repository.dart';

class SearchNewsUseCase {
  SearchNewsUseCase({required NewsRepository repository})
      : _repository = repository;

  final NewsRepository _repository;

  Future<List<NewsArticle>> execute(String query) async {
    final articles = await _repository.search(query);
    final sorted = List<NewsArticle>.from(articles);
    sorted.sort((a, b) {
      final aDate = a.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      final bDate = b.publishedAt ?? DateTime.fromMillisecondsSinceEpoch(0);
      return bDate.compareTo(aDate);
    });
    return sorted;
  }
}
