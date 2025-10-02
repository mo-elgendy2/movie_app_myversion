import 'package:flutter/material.dart';
import 'package:movie_app/core/components/widgets/custom_movie_shape.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';

///* poster and title
class MovieTop extends StatelessWidget {
  const MovieTop({super.key, required this.movieModel});
  final MovieModel movieModel;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.max,
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.center,
      spacing: 10,
      children: [
        SizedBox(
          width: 25.w,
          height: 16.h,
          child: CustomMovieShape(
            widget: Image.network(
              '${NetworkConstants.imageUrl}${movieModel.posterPath!}',
              fit: BoxFit.cover,
            ),
          ),
        ),
        Text(
          movieModel.title,
          style: context.semiB18.getColorByKey(ColorKey.reverseColor),
        ),
      ],
    );
  }
}
