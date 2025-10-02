import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';

part 'get_popular_movies_state.dart';

class GetPopularMoviesCubit extends Cubit<GetPopularMoviesState> {
  final MovieRepo _repo;

  GetPopularMoviesCubit({required MovieRepo repo})
      : _repo = repo,
        super(GetPopularMoviesInitial());

  getPopularMovies() async {
    emit(GetPopularMoviesLoading());
    try {
      final movies = await _repo.getMoviesFromCategory(
          category: MovieCategory.topRated, pageNumber: 1);
      emit(GetPopularMoviesSuccess(movies: movies.results));
    } catch (e) {
      emit(GetPopularMoviesFailed(e: e.toString()));
    }
  }
}
