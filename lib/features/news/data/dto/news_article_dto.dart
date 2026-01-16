class NewsArticleDto {
  NewsArticleDto({
    required this.sourceName,
    required this.title,
    required this.description,
    required this.url,
    required this.urlToImage,
    required this.publishedAt,
  });

  final String? sourceName;
  final String? title;
  final String? description;
  final String? url;
  final String? urlToImage;
  final DateTime? publishedAt;

  factory NewsArticleDto.fromJson(Map<String, dynamic> json) {
    final source = json['source'];
    final sourceName =
        source is Map<String, dynamic> ? source['name']?.toString() : null;
    final publishedAtRaw = json['publishedAt']?.toString();
    final publishedAt =
        publishedAtRaw != null ? DateTime.tryParse(publishedAtRaw) : null;

    return NewsArticleDto(
      sourceName: sourceName,
      title: json['title']?.toString(),
      description: json['description']?.toString(),
      url: json['url']?.toString(),
      urlToImage: json['urlToImage']?.toString(),
      publishedAt: publishedAt,
    );
  }
}
