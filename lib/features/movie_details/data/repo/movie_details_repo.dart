import 'package:movie_app/features/movie_details/data/data_source/movie_details_data_source.dart';
import 'package:movie_app/features/movie_details/data/models/movie_credits_model.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';
import 'package:movie_app/features/movie_details/data/models/movie_reviews_model.dart';

class MovieDetailsRepo {
  final MovieDetailsDataSource _dataSource;

  MovieDetailsRepo({required MovieDetailsDataSource dataSource})
      : _dataSource = dataSource;

  Future<MovieDetailModel> getMovieDetails({required int movieId}) async {
    final response = await _dataSource.getMovieDetails(movieId: movieId);
    final movieDetailModel = MovieDetailModel.fromJson(response.data);

    if (response.statusCode == 200) {
      return movieDetailModel;
    } else {
      throw "Error in db with statusCode ${response.statusCode}";
    }
  }

  Future<MovieCreditsResponse> getMovieCast({required int movieId}) async {
    final response = await _dataSource.getMovieCast(movieId: movieId);
    final movieDetailModel = MovieCreditsResponse.fromJson(response.data);

    if (response.statusCode == 200) {
      return movieDetailModel;
    } else {
      throw "Error in db with statusCode ${response.statusCode}";
    }
  }

  Future<MovieReviewsResponse> getMovieReviews(
      {required int movieId, required int pageNumber}) async {
    final response = await _dataSource.getMovieReviews(
        movieId: movieId, pageNumber: pageNumber);
    final movieReviewsResponse = MovieReviewsResponse.fromMap(response.data);

    if (response.statusCode == 200) {
      return movieReviewsResponse;
    } else {
      throw "Error in db with statusCode ${response.statusCode}";
    }
  }
}
