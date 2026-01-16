import '../../domain/entity/news_article.dart';

sealed class NewsState {
  const NewsState();
}

class NewsIdle extends NewsState {
  const NewsIdle();
}

class NewsLoading extends NewsState {
  const NewsLoading();
}

class NewsData extends NewsState {
  const NewsData(this.articles);

  final List<NewsArticle> articles;
}

class NewsEmpty extends NewsState {
  const NewsEmpty();
}

class NewsError extends NewsState {
  const NewsError(this.message);

  final String message;
}
