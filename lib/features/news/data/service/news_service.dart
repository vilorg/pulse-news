import 'dart:developer' as developer;

import 'package:rxdart/rxdart.dart';

import '../../../../core/error/app_exception.dart';
import '../../domain/usecase/search_news_usecase.dart';
import '../../presentation/controller/news_state.dart';

class NewsService {
  NewsService({required SearchNewsUseCase useCase, required String apiKey})
      : _useCase = useCase,
        _apiKey = apiKey {
    _state = _querySubject
        .switchMap(_search)
        .startWith(const NewsIdle())
        .shareReplay(maxSize: 1);
  }

  final SearchNewsUseCase _useCase;
  final String _apiKey;
  final PublishSubject<String> _querySubject = PublishSubject<String>();
  late final Stream<NewsState> _state;

  Stream<NewsState> get state => _state;

  void search(String query) {
    developer.log('Search requested: ${query.trim()}', name: 'NewsService');
    _querySubject.add(query);
  }

  Stream<NewsState> _search(String query) async* {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      developer.log('Empty query -> idle', name: 'NewsService');
      yield const NewsIdle();
      return;
    }
    if (_apiKey.trim().isEmpty) {
      developer.log('Missing NEWS_API_KEY', name: 'NewsService');
      yield const NewsError('Не задан NEWS_API_KEY в .env');
      return;
    }

    developer.log('Loading news for "$trimmed"', name: 'NewsService');
    yield const NewsLoading();
    try {
      final articles = await _useCase.execute(trimmed);
      if (articles.isEmpty) {
        developer.log('No news found', name: 'NewsService');
        yield const NewsEmpty();
      } else {
        developer.log(
          'News loaded: ${articles.length} items',
          name: 'NewsService',
        );
        yield NewsData(articles);
      }
    } on AppException catch (error) {
      developer.log('API error', name: 'NewsService', error: error.message);
      yield NewsError(error.message);
    } catch (_) {
      developer.log('Unknown error', name: 'NewsService');
      yield const NewsError('');
    }
  }

  void dispose() {
    _querySubject.close();
  }
}
