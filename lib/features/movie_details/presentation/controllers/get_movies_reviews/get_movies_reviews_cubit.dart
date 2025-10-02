import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/data/repo/movie_details_repo.dart';

import '../../../data/models/movie_reviews_model.dart';

part 'get_movies_reviews_state.dart';

class GetMoviesReviewsCubit extends Cubit<GetMoviesReviewsState> {
  final MovieDetailsRepo _repo;

  GetMoviesReviewsCubit({required MovieDetailsRepo repo})
      : _repo = repo,
        super(GetMoviesReviewsInitial());

  Future<void> getMovieReviews(
      {required int movieId, required int pageNumber}) async {
    emit(GetMoviesReviewsLoading());
    try {
      final MovieReviewsResponse movieReviewsResponse =
          await _repo.getMovieReviews(movieId: movieId, pageNumber: pageNumber);
      emit(GetMoviesReviewsSuccess(reviews: movieReviewsResponse.results));
    } catch (e) {
      emit(GetMoviesReviewsFailed(e: e.toString()));
    }
  }
}
