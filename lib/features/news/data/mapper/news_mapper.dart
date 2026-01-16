import '../../domain/entity/news_article.dart';
import '../dto/news_article_dto.dart';

class NewsMapper {
  NewsArticle toEntity(NewsArticleDto dto) {
    return NewsArticle(
      source: dto.sourceName,
      title: dto.title ?? '',
      description: dto.description,
      url: dto.url,
      urlToImage: dto.urlToImage,
      publishedAt: dto.publishedAt,
    );
  }
}
