part of 'get_movie_cast_cubit.dart';

sealed class GetMovieCastState {}

final class GetMovieCastInitial extends GetMovieCastState {}

final class GetMovieCastLoading extends GetMovieCastState {}

final class GetMovieCastSuccess extends GetMovieCastState {
  final List<Cast> casts;

  GetMovieCastSuccess({required this.casts});
}

final class GetMovieCastFailed extends GetMovieCastState {
  final String e;

  GetMovieCastFailed({required this.e});
}
