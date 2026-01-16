import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

import 'app.dart';
import 'core/env/app_env.dart';
import 'features/news/data/api/news_api_client.dart';
import 'features/news/data/api/news_api_routes.dart';
import 'features/news/data/repository/news_repository_impl.dart';
import 'features/news/data/service/news_service.dart';
import 'features/news/domain/usecase/search_news_usecase.dart';
import 'features/news/presentation/controller/news_controller.dart';

Future<void> mainCommon() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? apiKey;
  try {
    await dotenv.load(fileName: '.env');
    apiKey = dotenv.env['NEWS_API_KEY'];
  } on FileNotFoundError {
    apiKey = null;
  } catch (_) {
    apiKey = null;
  }

  final env = AppEnv(newsApiKey: apiKey);
  final dio = Dio(
    BaseOptions(
      baseUrl: NewsApiRoutes.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
    ),
  );

  final apiClient = NewsApiClient(dio: dio, apiKey: env.newsApiKey ?? '');
  final repository = NewsRepositoryImpl(apiClient: apiClient);
  final useCase = SearchNewsUseCase(repository: repository);
  final service = NewsService(useCase: useCase, apiKey: env.newsApiKey ?? '');
  final controller = NewsController(service: service);

  runApp(App(newsController: controller));
}
