import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/components/widgets/custom_save_movie_button.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/responsive/device_screen_info.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movie_cast/get_movie_cast_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_details/get_movies_details_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_reviews/get_movies_reviews_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_background.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_top.dart';
import 'package:movie_app/features/watch_list/presentaion/controllers/cubit/saved_movie_cubit.dart';

class MovieDetailScreen extends StatefulWidget {
  const MovieDetailScreen({super.key, required this.movieModel});
  final MovieModel movieModel;

  @override
  State<MovieDetailScreen> createState() => _MovieDetailScreenState();
}

class _MovieDetailScreenState extends State<MovieDetailScreen> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetMoviesDetailsCubit>()
        .getMovieDetails(movieId: widget.movieModel.id);
    context
        .read<GetMoviesReviewsCubit>()
        .getMovieReviews(movieId: widget.movieModel.id, pageNumber: 1);
    context.read<GetMovieCastCubit>().getMovieCase(
          movieId: widget.movieModel.id,
        );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Detail"),
        actions: [
          Builder(builder: (context) {
            return BlocBuilder<GetMoviesDetailsCubit, GetMoviesDetailsState>(
              buildWhen: (previous, current) =>
                  previous != current && current is GetMoviesDetailsSuccess,
              builder: (context, state) {
                if (state is GetMoviesDetailsLoading) {
                  return CircularProgressIndicator();
                }
                if (state is GetMoviesDetailsSuccess) {
                  context
                      .read<SavedMovieCubit>()
                      .movieExist(movie: state.movieDetail);
                  return CustomSaveMovieButton(
                    detailModel: state.movieDetail,
                  );
                }
                return Container();
              },
            );
          }),
        ],
      ),
      body: SizedBox(
        height: DeviceScreenInfo.screenHeight,
        width: DeviceScreenInfo.screenWidth,
        child: Stack(
          children: [
            Positioned.fill(
                child: MovieBackground(
              movieModel: widget.movieModel,
            )),
            Positioned(
                top: 18.h,
                left: 7.3.w,
                child: MovieTop(
                  movieModel: widget.movieModel,
                ))
          ],
        ),
      ),
    );
  }
}
