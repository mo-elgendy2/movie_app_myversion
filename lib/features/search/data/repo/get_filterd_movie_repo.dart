import 'package:movie_app/features/home/data/model/movies_response_model.dart';
import 'package:movie_app/features/search/data/data_source/get_filterd_movie_data_source.dart';

import '../../../../core/constants/language_enum.dart';

class GetFilteredMovieRepo {
  final GetFilteredMovieDataSource _dataSource;

  GetFilteredMovieRepo({required GetFilteredMovieDataSource dataSource})
      : _dataSource = dataSource;

  Future<MoviesResponseModel> getFilteredMovie(
      {required String movieSubName, required LanguageEnum language}) async {
    final response = await _dataSource.getFilteredMovie(
        movieSubName: movieSubName, language: language);
    if (response.statusCode == 200) {
      final filteredMovies = MoviesResponseModel.fromJson(response.data);
      return filteredMovies;
    }
    throw "Exception , StatusCode ${response.statusCode}";
  }
}
