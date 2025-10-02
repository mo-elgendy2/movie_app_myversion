import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';
import 'package:movie_app/features/watch_list/data/repo/saved_movie_repo.dart';

part 'saved_movie_state.dart';

class SavedMovieCubit extends Cubit<SavedMovieState> {
  final SavedMovieRepo _repo;

  SavedMovieCubit({required SavedMovieRepo repo})
      : _repo = repo,
        super(SavedMovieInitial());

  toggleSaveMovie({required MovieDetailModel movie}) {
    emit(SavedMovieToggling());
    try {
      final isSaved = _repo.toggleSaveMovie(model: movie);
      emit(SavedMovieToggeled(isSaved: isSaved));
    } catch (e) {
      emit(SavedMovieFailed(e: e.toString()));
    }
  }

  movieExist({required MovieDetailModel movie}) {
    emit(SavedMovieToggling());
    final isExist = _repo.getMovie(movieId: movie.id);
    isExist != null
        ? emit(SavedMovieToggeled(isSaved: true))
        : emit(SavedMovieToggeled(isSaved: false));
  }
}
