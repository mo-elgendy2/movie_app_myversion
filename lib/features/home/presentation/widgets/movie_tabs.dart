import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/home/presentation/controller/get_now_playing_movies/get_now_playing_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_popular_movies/get_popular_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_top_rated_movies/get_top_rated_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_upcoming_movies/get_upcoming_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/widgets/movies_grid.dart';

class MovieTabs extends StatefulWidget {
  const MovieTabs({super.key, required this.tabController});
  final TabController tabController;

  @override
  State<MovieTabs> createState() => _MovieTabsState();
}

class _MovieTabsState extends State<MovieTabs> {
  @override
  void initState() {
    super.initState();
    context.read<GetNowPlayingMoviesCubit>().getNowPlayingMovies();
    context.read<GetUpcomingMoviesCubit>().getUpcomingMovies();
    context.read<GetTopRatedMoviesCubit>().getTopRated();
    context.read<GetPopularMoviesCubit>().getPopularMovies();
  }

  @override
  Widget build(BuildContext context) {
    return TabBarView(controller: widget.tabController, children: [
      BlocBuilder<GetNowPlayingMoviesCubit, GetNowPlayingMoviesState>(
        builder: (context, state) {
          if (state is GetNowPlayingMoviesLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetNowPlayingMoviesSuccess) {
            return MoviesGrid(
              movies: state.movies,
            );
          }
          return Container();
        },
      ),
      BlocBuilder<GetUpcomingMoviesCubit, GetUpcomingMoviesState>(
        builder: (context, state) {
          if (state is GetUpcomingMoviesLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetUpcomingMoviesSuccess) {
            return MoviesGrid(
              movies: state.movies,
            );
          }
          return Container();
        },
      ),
      BlocBuilder<GetTopRatedMoviesCubit, GetTopRatedMoviesState>(
        builder: (context, state) {
          if (state is GetTopRatedMoviesLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetTopRatedMoviesSuccess) {
            return MoviesGrid(
              movies: state.movies,
            );
          }
          return Container();
        },
      ),
      BlocBuilder<GetPopularMoviesCubit, GetPopularMoviesState>(
        builder: (context, state) {
          if (state is GetPopularMoviesLoading) {
            return Center(
              child: CircularProgressIndicator(),
            );
          }
          if (state is GetPopularMoviesSuccess) {
            return MoviesGrid(
              movies: state.movies,
            );
          }
          return Container();
        },
      ),
    ]);
  }
}
