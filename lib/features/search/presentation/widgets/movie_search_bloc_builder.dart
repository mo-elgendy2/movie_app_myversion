import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/search/presentation/widgets/movie_search_list.dart';

import '../controllers/cubit/get_filterd_movies_cubit.dart';
import 'data_not_found.dart';

class MovieSearchBlocBuilder extends StatelessWidget {
  const MovieSearchBlocBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetFilteredMovieCubit, GetFilteredMovieState>(
      builder: (context, state) {
        if (state is GetFilteredMovieLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }

        if (state is GetFilteredMovieSuccess) {
          return MovieSearchList(movies: state.movies);
        }

        if (state is GetFilteredMovieFailed) {
          return DataNotFound();
        }
        return Container();
      },
    );
  }
}
