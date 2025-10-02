import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_details/get_movies_details_cubit.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/moive_detail_tabs/about_movie.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/moive_detail_tabs/movie_reviews.dart';

import '../../../../../core/responsive/device_screen_info.dart';
import '../movie_cast/movie_cast_list.dart';

class MovieDetailsTabViews extends StatelessWidget {
  const MovieDetailsTabViews({super.key, required this.tabController});
  final TabController tabController;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
        width: DeviceScreenInfo.screenWidth,
        height: DeviceScreenInfo.screenHeight / 1.5,
        child: TabBarView(
            physics: BouncingScrollPhysics(),
            controller: tabController,
            children: [
              // Container(
              //   color: Colors.red,
              // ),
              // Container(
              //   color: Colors.blue,
              // ),
              BlocBuilder<GetMoviesDetailsCubit, GetMoviesDetailsState>(
                builder: (context, state) {
                  if (state is GetMoviesDetailsSuccess) {
                    return AboutMovie(
                      movieDetails: state.movieDetail.overview,
                    );
                  }
                  if (state is GetMoviesDetailsLoading) {
                    return Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  return Container();
                },
              ),
              MovieReviews(),
              MovieCastList(),
            ]));
  }
}
