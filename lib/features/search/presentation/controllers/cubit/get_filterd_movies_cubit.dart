import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/search/data/repo/get_filterd_movie_repo.dart';

import '../../../../../core/constants/language_enum.dart';

part 'get_filterd_movies_state.dart';

class GetFilteredMovieCubit extends Cubit<GetFilteredMovieState> {
  final GetFilteredMovieRepo _repo;

  GetFilteredMovieCubit({required GetFilteredMovieRepo repo})
      : _repo = repo,
        super(GetFilteredMovieInitial());

  Future<void> getFilteredMovie(
      {required String movieSubName, required LanguageEnum language}) async {
    emit(GetFilteredMovieLoading());
    try {
      final movieResponse = await _repo.getFilteredMovie(
          movieSubName: movieSubName, language: language);
      if (movieResponse.results.isNotEmpty) {
        emit(GetFilteredMovieSuccess(movies: movieResponse.results));
      } else {
        emit(GetFilteredMovieFailed(e: "No data exist"));
      }
    } catch (e) {
      emit(GetFilteredMovieFailed(e: e.toString()));
    }
  }
}
