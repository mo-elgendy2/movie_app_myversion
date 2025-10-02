part of 'get_now_playing_movies_cubit.dart';

sealed class GetNowPlayingMoviesState {}

final class GetNowPlayingMoviesInitial extends GetNowPlayingMoviesState {}

final class GetNowPlayingMoviesLoading extends GetNowPlayingMoviesState {}

final class GetNowPlayingMoviesSuccess extends GetNowPlayingMoviesState {
  final List<MovieModel> movies;

  GetNowPlayingMoviesSuccess({required this.movies});
}

final class GetNowPlayingMoviesFailed extends GetNowPlayingMoviesState {
  final Exception e;

  GetNowPlayingMoviesFailed({required this.e});
}
