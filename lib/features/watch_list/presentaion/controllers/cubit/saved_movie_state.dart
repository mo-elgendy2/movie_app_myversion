part of 'saved_movie_cubit.dart';

sealed class SavedMovieState {}

final class SavedMovieInitial extends SavedMovieState {}

final class SavedMovieToggling extends SavedMovieState {}

final class SavedMovieToggeled extends SavedMovieState {
  final bool isSaved;

  SavedMovieToggeled({required this.isSaved});
}

final class SavedMovieFailed extends SavedMovieState {
  final String e;

  SavedMovieFailed({required this.e});
}

final class SavedMovieLoaded extends SavedMovieState {
  final List<MovieDetailModel> movies;

  SavedMovieLoaded({required this.movies});
}
