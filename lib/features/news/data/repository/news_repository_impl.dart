import '../../domain/entity/news_article.dart';
import '../../domain/repository/news_repository.dart';
import '../api/news_api_client.dart';
import '../mapper/news_mapper.dart';

class NewsRepositoryImpl implements NewsRepository {
  NewsRepositoryImpl({required NewsApiClient apiClient}) : _apiClient = apiClient;

  final NewsApiClient _apiClient;
  final NewsMapper _mapper = NewsMapper();

  @override
  Future<List<NewsArticle>> search(String query) async {
    final response = await _apiClient.fetchEverything(query);
    return response.articles.map(_mapper.toEntity).toList();
  }
}
