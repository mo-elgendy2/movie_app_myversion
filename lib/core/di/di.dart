import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_app/core/app_settings/hive_init.dart';
import 'package:movie_app/features/home/presentation/controller/get_now_playing_movies/get_now_playing_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_popular_movies/get_popular_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_top_rated_movies/get_top_rated_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_trending_movies/slider_controller_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_upcoming_movies/get_upcoming_movies_cubit.dart';
import 'package:movie_app/features/movie/data/data_source/movie_data_source.dart';
import 'package:movie_app/features/movie/data/repo/movie_repo.dart';
import 'package:movie_app/features/movie_details/data/data_source/movie_details_data_source.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';
import 'package:movie_app/features/movie_details/data/repo/movie_details_repo.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movie_cast/get_movie_cast_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_details/get_movies_details_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_reviews/get_movies_reviews_cubit.dart';
import 'package:movie_app/features/search/data/data_source/get_filterd_movie_data_source.dart';
import 'package:movie_app/features/search/data/repo/get_filterd_movie_repo.dart';
import 'package:movie_app/features/search/presentation/controllers/cubit/get_filterd_movies_cubit.dart';
import 'package:movie_app/features/watch_list/data/data_source/saved_movie_data_source.dart';
import 'package:movie_app/features/watch_list/data/repo/saved_movie_repo.dart';
import 'package:movie_app/features/watch_list/presentaion/controllers/cubit/saved_movie_cubit.dart';

import '../constants/network_constants.dart';

GetIt getIt = GetIt.I;

///* arrangement is important
init() {
  _initSource();
  _initDataSource();
  _initRepos();
  _initCubits();
}

///* initDio has `options` and `interceptors` that send token in each request
void _initSource() {
  late Dio dio;
  BaseOptions options = BaseOptions(
    baseUrl: NetworkConstants.baseUrl,
    headers: {NetworkConstants.tokenKey: 'Bearer ${NetworkConstants.token}'},
    contentType: NetworkConstants.contentType,
    queryParameters: {'language': 'en-US'},
  );
  dio = Dio(options);

  getIt.registerLazySingleton<Dio>(
    () => dio,
  );

  getIt.registerSingleton<Box<MovieDetailModel>>(
      Hive.box<MovieDetailModel>(Boxes.savedBox.name));
}

void _initDataSource() {
  getIt.registerLazySingleton<MovieDataSource>(
    () => MovieDataSource(dio: getIt<Dio>()),
  );

  getIt.registerLazySingleton<MovieDetailsDataSource>(
    () => MovieDetailsDataSource(dio: getIt<Dio>()),
  );

  getIt.registerLazySingleton<SavedMovieDataSource>(
    () => SavedMovieDataSource(box: getIt<Box<MovieDetailModel>>()),
  );
  getIt.registerLazySingleton<GetFilteredMovieDataSource>(
    () => GetFilteredMovieDataSource(dio: getIt<Dio>()),
  );
}

void _initRepos() {
  getIt.registerLazySingleton<MovieRepo>(
    () => MovieRepo(dataSource: getIt<MovieDataSource>()),
  );
  getIt.registerLazySingleton<MovieDetailsRepo>(
    () => MovieDetailsRepo(dataSource: getIt<MovieDetailsDataSource>()),
  );

  getIt.registerLazySingleton<SavedMovieRepo>(
    () => SavedMovieRepo(dataSource: getIt<SavedMovieDataSource>()),
  );
  getIt.registerLazySingleton<GetFilteredMovieRepo>(
    () => GetFilteredMovieRepo(dataSource: getIt<GetFilteredMovieDataSource>()),
  );
}

void _initCubits() {
  getIt.registerFactory<SliderControllerCubit>(
    () => SliderControllerCubit(repo: getIt<MovieRepo>()),
  );

  getIt.registerFactory<GetNowPlayingMoviesCubit>(
    () => GetNowPlayingMoviesCubit(repo: getIt<MovieRepo>()),
  );
  getIt.registerFactory<GetUpcomingMoviesCubit>(
    () => GetUpcomingMoviesCubit(repo: getIt<MovieRepo>()),
  );
  getIt.registerFactory<GetTopRatedMoviesCubit>(
    () => GetTopRatedMoviesCubit(repo: getIt<MovieRepo>()),
  );
  getIt.registerFactory<GetPopularMoviesCubit>(
    () => GetPopularMoviesCubit(repo: getIt<MovieRepo>()),
  );
  getIt.registerFactory<GetMoviesDetailsCubit>(
    () => GetMoviesDetailsCubit(repo: getIt<MovieDetailsRepo>()),
  );
  getIt.registerFactory<GetMoviesReviewsCubit>(
    () => GetMoviesReviewsCubit(repo: getIt<MovieDetailsRepo>()),
  );

  getIt.registerFactory<SavedMovieCubit>(
    () => SavedMovieCubit(repo: getIt<SavedMovieRepo>()),
  );
  getIt.registerFactory<GetMovieCastCubit>(
    () => GetMovieCastCubit(repo: getIt<MovieDetailsRepo>()),
  );
  getIt.registerFactory<GetFilteredMovieCubit>(
    () => GetFilteredMovieCubit(repo: getIt<GetFilteredMovieRepo>()),
  );
}
