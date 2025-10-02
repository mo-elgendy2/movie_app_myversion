import 'dart:developer';

import 'package:movie_app/features/home/domain/movies_poster_entity.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';

import '../../../home/data/model/movies_response_model.dart';

class MovieRepo {
  final MovieDataSource _dataSource;

  MovieRepo({required MovieDataSource dataSource}) : _dataSource = dataSource;

  Future<MoviesPosterEntity> getMoviesPoster() async {
    try {
      // log("getMovies");
      final response = await _dataSource.getMovies();
      log("type of ${response.data.runtimeType}");
      // log("${json.decode(response.data)}");
      final Map<String, dynamic> data = response.data;
      return MoviesPosterEntity.fromMap(data);
    } on Exception catch (e) {
      throw '(MovieRepo) throw error : ${e.runtimeType}';
    }
  }

  Future<MoviesResponseModel> getMoviesFromCategory({
    required MovieCategory category,
    required int pageNumber,
  }) async {
    try {
      final res = switch (category) {
        MovieCategory.nowPlaying => await _dataSource.getMoviesFromCategory(
            category: MovieCategory.nowPlaying, pageNumber: pageNumber),
        MovieCategory.popular => await _dataSource.getMoviesFromCategory(
            category: MovieCategory.popular, pageNumber: pageNumber),
        MovieCategory.topRated => await _dataSource.getMoviesFromCategory(
            category: MovieCategory.topRated, pageNumber: pageNumber),
        MovieCategory.upcoming => await _dataSource.getMoviesFromCategory(
            category: MovieCategory.upcoming, pageNumber: pageNumber),
      };
      if (res.statusCode == 200) {
        return MoviesResponseModel.fromJson(res.data);
      } else {
        throw "StatuesCode ${res.statusCode}";
      }
    } catch (e) {
      throw '(MovieRepo) Error: $e';
    }
  }
}
