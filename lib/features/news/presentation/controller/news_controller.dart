import '../../data/service/news_service.dart';
import 'news_state.dart';

class NewsController {
  NewsController({required NewsService service}) : _service = service;

  final NewsService _service;

  Stream<NewsState> get state => _service.state;

  void search(String query) {
    _service.search(query);
  }

  void dispose() {
    _service.dispose();
  }
}
