import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';
import 'package:movie_app/features/movie_details/data/repo/movie_details_repo.dart';

part 'get_movies_details_state.dart';

class GetMoviesDetailsCubit extends Cubit<GetMoviesDetailsState> {
  final MovieDetailsRepo _repo;

  GetMoviesDetailsCubit({required MovieDetailsRepo repo})
      : _repo = repo,
        super(GetMoviesDetailsInitial());

  Future<void> getMovieDetails({required int movieId}) async {
    emit(GetMoviesDetailsLoading());
    try {
      final movieDetail = await _repo.getMovieDetails(movieId: movieId);
      emit(GetMoviesDetailsSuccess(movieDetail: movieDetail));
    } catch (e) {
      emit(GetMoviesDetailsFailed(e: e.toString()));
    }
  }
}
