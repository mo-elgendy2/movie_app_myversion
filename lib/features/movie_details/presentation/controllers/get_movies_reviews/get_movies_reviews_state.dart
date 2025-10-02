part of 'get_movies_reviews_cubit.dart';

sealed class GetMoviesReviewsState {}

final class GetMoviesReviewsInitial extends GetMoviesReviewsState {}

final class GetMoviesReviewsLoading extends GetMoviesReviewsState {}

final class GetMoviesReviewsSuccess extends GetMoviesReviewsState {
  final List<MovieReviewModel> reviews;

  GetMoviesReviewsSuccess({required this.reviews});
}

final class GetMoviesReviewsFailed extends GetMoviesReviewsState {
  final String e;

  GetMoviesReviewsFailed({required this.e});
}
