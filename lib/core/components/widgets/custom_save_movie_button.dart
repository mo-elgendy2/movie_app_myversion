import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';

import '../../../features/watch_list/presentaion/controllers/cubit/saved_movie_cubit.dart';

class CustomSaveMovieButton extends StatelessWidget {
  const CustomSaveMovieButton({super.key, required this.detailModel});
  final MovieDetailModel detailModel;
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SavedMovieCubit, SavedMovieState>(
      buildWhen: (previous, current) =>
          previous != current && current is SavedMovieToggeled,
      builder: (context, state) {
        if (state is SavedMovieToggeled) {
          return IconButton(
              onPressed: () {
                context
                    .read<SavedMovieCubit>()
                    .toggleSaveMovie(movie: detailModel);
              },
              icon: Icon(
                  state.isSaved ? Icons.bookmark : Icons.bookmark_outline));
        } else {
          return CircularProgressIndicator();
        }
      },
    );
  }
}
