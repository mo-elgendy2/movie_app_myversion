import 'package:dio/dio.dart';
import 'package:movie_app/core/constants/language_enum.dart';
import 'package:movie_app/core/constants/network_constants.dart';

class GetFilteredMovieDataSource {
  final Dio _dio;

  GetFilteredMovieDataSource({required Dio dio}) : _dio = dio;

  Future<Response> getFilteredMovie(
      {required String movieSubName, required LanguageEnum language}) async {
    final response = await _dio.get(
      EndPoints.search,
      queryParameters: {
        NetworkConstants.langKey: language.name,
        NetworkConstants.queryKey: movieSubName
      },
    );

    return response;
  }
}
