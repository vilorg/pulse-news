import '../entity/news_article.dart';

abstract class NewsRepository {
  Future<List<NewsArticle>> search(String query);
}
