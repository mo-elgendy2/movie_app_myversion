import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/components/widgets/icon_and_text.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/movie_details/presentation/controllers/get_movies_details/get_movies_details_cubit.dart';

class MovieDetailSection extends StatelessWidget {
  const MovieDetailSection({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GetMoviesDetailsCubit, GetMoviesDetailsState>(
      builder: (context, state) {
        if (state is GetMoviesDetailsLoading) {
          return Center(
            child: CircularProgressIndicator(),
          );
        }
        if (state is GetMoviesDetailsSuccess) {
          return SizedBox(
            height: 3.5.h,
            child: Row(
              spacing: 3.1.w,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconAndText(
                  icon: Icons.calendar_today_outlined,
                  text: state.movieDetail.releaseDate.split('-')[0],
                ),
                VerticalDivider(
                  endIndent: .6.h,
                  indent: .6.h,
                ),
                IconAndText(
                    icon: Icons.access_time,
                    text: "${state.movieDetail.runtime} Minutes"),
                VerticalDivider(
                  endIndent: .6.h,
                  indent: .6.h,
                ),
                IconAndText(
                    icon: Icons.confirmation_num_outlined, text: "Action"),
              ],
            ),
          );
        }
        return Container();
      },
    );
  }
}
