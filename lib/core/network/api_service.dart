import 'package:dio/dio.dart';

class DioClient {
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: 'https://api.themoviedb.org/3/',
      connectTimeout: const Duration(seconds: 10),
      receiveTimeout: const Duration(seconds: 10),
      headers: {
        'Accept': 'application/json',
      },
    ),
  );

  // 🔹 ضع هنا الـ API Key الصحيح اللي اشتغل في Postman
  static const String _apiKey = '8d94c0cee3d6e42f819adc0e28896ead';

  Future<Response> getMovies( {int page = 1}) async {
    try {
      final response = await _dio.get(
        'discover/movie',
        queryParameters: {
          'include_adult': false,
          'include_video': false,
          'language': 'en-US',
          'page': page,
          'sort_by': 'popularity.desc',
          'api_key': _apiKey,
        },
      );

      print('✅ Response Status: ${response.statusCode}');
      print('✅ Response Data: ${response.data}');
      return response;
    } on DioException catch (e) {
      print('🚨 DioException caught');
      print('Message: ${e.message}');
      print('Type: ${e.type}');
      if (e.response != null) {
        print('Status Code: ${e.response?.statusCode}');
        print('Data: ${e.response?.data}');
        print('Headers: ${e.response?.headers}');
      }
      rethrow; // يسيب الخطأ للـBloc أو Repo يتعامل معاه
    }
  }
}
