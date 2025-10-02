import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/di/di.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/core/components/widgets/custom_movie_shape.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movie_cast/get_movie_cast_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_details/get_movies_details_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_reviews/get_movies_reviews_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/view/movie_detail_screen.dart';

class MoviesGrid extends StatelessWidget {
  const MoviesGrid({super.key, required this.movies});
  final List<MovieModel> movies;

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      physics: NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          mainAxisSpacing: 5.w,
          crossAxisSpacing: 2.h,
          childAspectRatio: .75),
      itemCount: movies.length,
      itemBuilder: (context, index) => CustomMovieShape(
        onTap: () {
          Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => MultiBlocProvider(
                  providers: [
                    BlocProvider(
                      create: (context) => getIt<GetMoviesDetailsCubit>(),
                    ),
                    BlocProvider(
                      create: (context) => getIt<GetMoviesReviewsCubit>(),
                    ),
                    BlocProvider(
                      create: (context) => getIt<GetMovieCastCubit>(),
                    ),
                  ],
                  child: MovieDetailScreen(movieModel: movies[index]),
                ),
              ));
        },
        widget: Image.network(
          '${NetworkConstants.imageUrl}${movies[index].posterPath}',
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
