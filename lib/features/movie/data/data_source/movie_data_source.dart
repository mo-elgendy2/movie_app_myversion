import 'package:dio/dio.dart';
import 'package:movie_app/core/constants/network_constants.dart';

enum MovieCategory { nowPlaying, popular, topRated, upcoming }

class MovieDataSource {
  final Dio dio;

  MovieDataSource({required this.dio});

  Future<Response> getMovies() async {
    final response = await dio.get(EndPoints.movieTrend);
    return response;
  }

  Future<Response> getMoviesFromCategory(
      {required MovieCategory category, required int pageNumber}) async {
    final res = switch (category) {
      MovieCategory.nowPlaying => await dio
          .get(EndPoints.nowPlaying, queryParameters: {'page': pageNumber}),
      MovieCategory.popular =>
        await dio.get(EndPoints.popular, queryParameters: {'page': pageNumber}),
      MovieCategory.topRated => await dio
          .get(EndPoints.topRated, queryParameters: {'page': pageNumber}),
      MovieCategory.upcoming =>
        await dio.get(EndPoints.upComing, queryParameters: {'page': pageNumber})
    };

    return res;
  }
}
