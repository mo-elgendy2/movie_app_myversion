part of 'get_movies_details_cubit.dart';

sealed class GetMoviesDetailsState {}

final class GetMoviesDetailsInitial extends GetMoviesDetailsState {}

final class GetMoviesDetailsLoading extends GetMoviesDetailsState {}

final class GetMoviesDetailsSuccess extends GetMoviesDetailsState {
  final MovieDetailModel movieDetail;

  GetMoviesDetailsSuccess({required this.movieDetail});
}

final class GetMoviesDetailsFailed extends GetMoviesDetailsState {
  final String e;

  GetMoviesDetailsFailed({required this.e});
}
