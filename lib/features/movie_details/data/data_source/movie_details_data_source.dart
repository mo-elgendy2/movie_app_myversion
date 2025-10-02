import 'package:dio/dio.dart';
import 'package:movie_app/core/constants/network_constants.dart';

class MovieDetailsDataSource {
  final Dio dio;

  MovieDetailsDataSource({required this.dio});

  Future<Response<dynamic>> getMovieDetails({required int movieId}) async {
    final response = await dio.get('${EndPoints.detail}/$movieId');
    return response;
  }

  Future<Response> getMovieReviews(
      {required int movieId, required int pageNumber}) async {
    final response = await dio.get('${EndPoints.detail}/$movieId/reviews',
        queryParameters: {'page': pageNumber});
    return response;
  }

  Future<Response> getMovieCast({required int movieId}) async {
    final response = await dio.get(
      '${EndPoints.detail}/$movieId/credits',
    );
    return response;
  }
}
