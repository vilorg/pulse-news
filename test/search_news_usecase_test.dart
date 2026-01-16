import 'package:flutter_test/flutter_test.dart';
import 'package:pulsenews/features/news/domain/entity/news_article.dart';
import 'package:pulsenews/features/news/domain/repository/news_repository.dart';
import 'package:pulsenews/features/news/domain/usecase/search_news_usecase.dart';

class _FakeNewsRepository implements NewsRepository {
  _FakeNewsRepository(this.articles);

  final List<NewsArticle> articles;

  @override
  Future<List<NewsArticle>> search(String query) async {
    return articles;
  }
}

void main() {
  test('sorts by publishedAt descending', () async {
    final repo = _FakeNewsRepository([
      NewsArticle(
        source: 'A',
        title: 'First',
        description: null,
        url: null,
        urlToImage: null,
        publishedAt: DateTime(2023, 1, 10),
      ),
      NewsArticle(
        source: 'B',
        title: 'Second',
        description: null,
        url: null,
        urlToImage: null,
        publishedAt: DateTime(2024, 2, 2),
      ),
      NewsArticle(
        source: 'C',
        title: 'Third',
        description: null,
        url: null,
        urlToImage: null,
        publishedAt: null,
      ),
    ]);

    final useCase = SearchNewsUseCase(repository: repo);
    final result = await useCase.execute('flutter');

    expect(result.first.title, 'Second');
    expect(result.last.title, 'Third');
  });
}
