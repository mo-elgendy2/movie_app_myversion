part of 'get_upcoming_movies_cubit.dart';

sealed class GetUpcomingMoviesState {}

final class GetUpcomingMoviesInitial extends GetUpcomingMoviesState {}

final class GetUpcomingMoviesLoading extends GetUpcomingMoviesState {}

final class GetUpcomingMoviesSuccess extends GetUpcomingMoviesState {
  final List<MovieModel> movies;

  GetUpcomingMoviesSuccess({required this.movies});
}

final class GetUpcomingMoviesFailed extends GetUpcomingMoviesState {
  final String e;

  GetUpcomingMoviesFailed({required this.e});
}
