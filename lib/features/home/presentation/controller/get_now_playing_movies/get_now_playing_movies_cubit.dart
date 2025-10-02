import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';

part 'get_now_playing_movies_state.dart';

class GetNowPlayingMoviesCubit extends Cubit<GetNowPlayingMoviesState> {
  final MovieRepo _repo;

  GetNowPlayingMoviesCubit({required MovieRepo repo})
      : _repo = repo,
        super(GetNowPlayingMoviesInitial());

  getNowPlayingMovies() async {
    emit(GetNowPlayingMoviesLoading());
    try {
      final model = await _repo.getMoviesFromCategory(
          category: MovieCategory.nowPlaying, pageNumber: 1);
      emit(GetNowPlayingMoviesSuccess(movies: model.results));
    } on Exception catch (e) {
      emit(GetNowPlayingMoviesFailed(e: e));
    }
  }
}
