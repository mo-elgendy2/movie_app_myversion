import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/data/models/movie_credits_model.dart';
import 'package:movie_app/features/movie_details/data/repo/movie_details_repo.dart';

part 'get_movie_cast_state.dart';

class GetMovieCastCubit extends Cubit<GetMovieCastState> {
  final MovieDetailsRepo _repo;

  GetMovieCastCubit({required MovieDetailsRepo repo})
      : _repo = repo,
        super(GetMovieCastInitial());

  getMovieCase({required int movieId}) async {
    emit(GetMovieCastLoading());
    try {
      final creditsResponse = await _repo.getMovieCast(movieId: movieId);
      emit(GetMovieCastSuccess(casts: creditsResponse.cast));
    } catch (e) {
      emit(GetMovieCastFailed(e: e.toString()));
    }
  }
}
