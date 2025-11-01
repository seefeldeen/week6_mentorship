import 'package:dio/dio.dart';
import '../../../../core/network/api_service.dart';
import '../models/movie_model.dart';

class MovieRepository {
  final DioClient _client;
  MovieRepository(this._client);

  Future<List<MovieModel>> fetchMovies({int page = 1}) async {
    final Response response = await _client.getMovies(page: page);

    print("✅ Response Status: ${response.statusCode}");
    print("✅ Response Data: ${response.data}");

    if (response.statusCode == 200) {
      final data = response.data;

      // تأكد إن الداتا جايه بشكل مظبوط
      if (data != null && data['results'] != null) {
        final List results = data['results'];
        return results
            .map((json) => MovieModel.fromJson(json))
            .toList()
            .cast<MovieModel>();
      } else {
        throw Exception("Invalid response structure");
      }
    } else {
      throw Exception("Failed with status ${response.statusCode}");
    }
  }
}
