import 'news_article_dto.dart';

class NewsResponseDto {
  NewsResponseDto({required this.articles});

  final List<NewsArticleDto> articles;

  factory NewsResponseDto.fromJson(Map<String, dynamic> json) {
    final items = json['articles'] as List<dynamic>? ?? [];
    final articles = items
        .whereType<Map<String, dynamic>>()
        .map(NewsArticleDto.fromJson)
        .toList();
    return NewsResponseDto(articles: articles);
  }
}
