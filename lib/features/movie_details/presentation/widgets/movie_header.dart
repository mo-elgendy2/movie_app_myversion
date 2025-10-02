import 'package:flutter/material.dart';
import 'package:movie_app/core/components/widgets/custom_movie_shape.dart';
import 'package:movie_app/core/components/widgets/icon_and_text.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';

////* background image and rating
class MovieHeader extends StatelessWidget {
  const MovieHeader({super.key, required this.movieModel});
  final MovieModel movieModel;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 24.5.h,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomMovieShape(
                // widget: Placeholder(),
                widget: movieModel.backdropPath != null
                    ? Image.network(
                        '${NetworkConstants.imageUrl}${movieModel.backdropPath}',
                        fit: BoxFit.cover,
                      )
                    : Placeholder()),
          ),
          Positioned(
            bottom: 1.2.h,
            right: 3.w,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 2.3.w, vertical: .5.h),
              decoration: BoxDecoration(
                  color: getColor(ColorKey.primaryColor),
                  borderRadius: BorderRadius.circular(8)),
              child: IconAndText(
                  colorKey: ColorKey.ratingColor,
                  icon: Icons.star_border_outlined,
                  text: movieModel.voteAverage.toStringAsFixed(1)),
            ),
          )
        ],
      ),
    );
  }
}
