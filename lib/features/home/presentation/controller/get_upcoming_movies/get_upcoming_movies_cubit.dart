import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';

part 'get_upcoming_movies_state.dart';

class GetUpcomingMoviesCubit extends Cubit<GetUpcomingMoviesState> {
  final MovieRepo _repo;

  GetUpcomingMoviesCubit({required MovieRepo repo})
      : _repo = repo,
        super(GetUpcomingMoviesInitial());

  getUpcomingMovies() async {
    emit(GetUpcomingMoviesLoading());
    try {
      final movies = await _repo.getMoviesFromCategory(
          category: MovieCategory.upcoming, pageNumber: 1);

      emit(GetUpcomingMoviesSuccess(movies: movies.results));
    } catch (e) {
      emit(GetUpcomingMoviesFailed(e: e.toString()));
    }
  }
}
