import 'package:flutter/material.dart';
import 'package:movie_app/core/components/widgets/custom_movie_shape.dart';
import 'package:movie_app/core/components/widgets/icon_and_text.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';

class MovieSearchShape extends StatelessWidget {
  const MovieSearchShape({super.key, required this.movie});
  final MovieModel movie;
  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: 3.w,
      children: [
        CustomMovieShape(
            widget: Image.network(
          movie.posterPath != null
              ? '${NetworkConstants.imageUrl}${movie.posterPath}'
              : 'https://ih1.redbubble.net/image.4905811447.8675/flat,750x,075,f-pad,750x1000,f8f8f8.jpg',
          fit: BoxFit.cover,
          width: 24.23.w,
          // height: 16.h,
        )),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            spacing: .6.h,
            children: [
              Text(
                // wrapper here
                softWrap: true,
                overflow: TextOverflow.visible,
                movie.title,
                style: context.reg16
                    .getColorByKey(ColorKey.reverseColor)
                    .copyWith(overflow: TextOverflow.clip),
              ),
              IconAndText(
                icon: Icons.star_outline,
                text: movie.voteAverage.toStringAsFixed(1),
                colorKey: ColorKey.ratingColor,
              ),
              IconAndText(
                icon: Icons.confirmation_num_outlined,
                text: "Action",
              ),
              IconAndText(
                icon: Icons.calendar_today_outlined,
                text: movie.releaseDate.split("-")[0],
              ),

              ///* fixed number
              IconAndText(
                icon: Icons.schedule,
                text: "120 minutes",
              ),
            ],
          ),
        )
      ],
    );
  }
}
