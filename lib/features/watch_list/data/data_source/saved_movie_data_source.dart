import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';

class SavedMovieDataSource {
  final Box<MovieDetailModel> _box;

  SavedMovieDataSource({required Box<MovieDetailModel> box}) : _box = box;

  Iterable<MovieDetailModel> getAllSavedCategories() {
    return _box.values;
  }

  MovieDetailModel? getMovie({required int movieId}) {
    return _box.get(movieId);
  }

  void saveMovie({required MovieDetailModel model}) {
    _box.put(model.id, model);
  }

  void removeMovie({required MovieDetailModel model}) {
    _box.delete(model.id);
  }
}
