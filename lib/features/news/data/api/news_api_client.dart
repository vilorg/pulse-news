import 'dart:developer' as developer;

import 'package:dio/dio.dart';

import '../../../../core/error/app_exception.dart';
import '../dto/news_response_dto.dart';
import 'news_api_routes.dart';

class NewsApiClient {
  NewsApiClient({required Dio dio, required String apiKey})
      : _dio = dio,
        _apiKey = apiKey;

  final Dio _dio;
  final String _apiKey;

  Future<NewsResponseDto> fetchEverything(String query) async {
    try {
      developer.log('Requesting NewsAPI', name: 'NewsApiClient');
      final response = await _dio.get(
        NewsApiRoutes.everything,
        queryParameters: {
          'q': query,
          'sortBy': 'publishedAt',
          'apiKey': _apiKey,
        },
      );
      final data = response.data;
      if (data is Map<String, dynamic>) {
        if (data['status'] != 'ok') {
          final message = data['message']?.toString() ?? '';
          developer.log(
            'NewsAPI error response: $message',
            name: 'NewsApiClient',
          );
          throw AppException(message);
        }
        return NewsResponseDto.fromJson(data);
      }
      developer.log('NewsAPI invalid response', name: 'NewsApiClient');
      throw const AppException();
    } on DioException catch (error) {
      final data = error.response?.data;
      if (data is Map<String, dynamic>) {
        final message = data['message']?.toString() ?? '';
        developer.log('NewsAPI Dio error: $message', name: 'NewsApiClient');
        throw AppException(message);
      }
      developer.log('NewsAPI Dio error', name: 'NewsApiClient');
      throw const AppException();
    } on AppException {
      rethrow;
    } catch (_) {
      developer.log('NewsAPI unknown error', name: 'NewsApiClient');
      throw const AppException();
    }
  }
}
