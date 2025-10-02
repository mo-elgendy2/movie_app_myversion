import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_reviews/get_movies_reviews_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_reviews/custom_review_shape.dart';

class MovieReviews extends StatelessWidget {
  const MovieReviews({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetMoviesReviewsCubit, GetMoviesReviewsState>(
      builder: (context, state) {
        if (state is GetMoviesReviewsLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is GetMoviesReviewsSuccess) {
          final reviews = state.reviews;
          return ListView.separated(
            separatorBuilder: (context, index) {
              return Gap(3.h);
            },
            itemCount: reviews.length,
            itemBuilder: (context, index) {
              return CustomReviewShape(model: reviews[index]);
            },
          );
        }

        return Container();
      },
    );
  }
}
