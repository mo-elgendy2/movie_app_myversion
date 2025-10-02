import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';

part 'get_top_rated_movies_state.dart';

class GetTopRatedMoviesCubit extends Cubit<GetTopRatedMoviesState> {
  final MovieRepo _repo;

  GetTopRatedMoviesCubit({required MovieRepo repo})
      : _repo = repo,
        super(GetTopRatedMoviesInitial());

  getTopRated() async {
    emit(GetTopRatedMoviesLoading());
    try {
      final movies = await _repo.getMoviesFromCategory(
          category: MovieCategory.topRated, pageNumber: 1);

      emit(GetTopRatedMoviesSuccess(movies: movies.results));
    } catch (e) {
      emit(GetTopRatedMoviesFailed(e: e.toString()));
    }
  }
}
