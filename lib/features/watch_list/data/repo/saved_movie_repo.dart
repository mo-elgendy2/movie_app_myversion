import 'package:movie_app/features/watch_list/data/data_source/saved_movie_data_source.dart';

import '../../../movie_details/data/models/movie_detail_model.dart';

class SavedMovieRepo {
  final SavedMovieDataSource _dataSource;

  SavedMovieRepo({required SavedMovieDataSource dataSource})
      : _dataSource = dataSource;

  List<MovieDetailModel> getAllSavedCategories() {
    return _dataSource.getAllSavedCategories().toList();
  }

  MovieDetailModel? getMovie({required int movieId}) {
    final movie = _dataSource.getMovie(movieId: movieId);
    return movie;
  }

  bool toggleSaveMovie({required MovieDetailModel model}) {
    final movie = getMovie(movieId: model.id);

    if (movie == null) {
      _saveMovie(model: model);
      return true;
    } else {
      _removeMovie(model: model);
      return false;
    }
  }

  void _saveMovie({required MovieDetailModel model}) {
    _dataSource.saveMovie(model: model);
  }

  void _removeMovie({required MovieDetailModel model}) {
    _dataSource.removeMovie(model: model);
  }
}
