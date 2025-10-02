part of 'get_filterd_movies_cubit.dart';

sealed class GetFilteredMovieState {}

final class GetFilteredMovieInitial extends GetFilteredMovieState {}

final class GetFilteredMovieLoading extends GetFilteredMovieState {}

final class GetFilteredMovieSuccess extends GetFilteredMovieState {
  final List<MovieModel> movies;

  GetFilteredMovieSuccess({required this.movies});
}

final class GetFilteredMovieFailed extends GetFilteredMovieState {
  final String e;

  GetFilteredMovieFailed({required this.e});
}
