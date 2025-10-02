import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';

class AboutMovie extends StatelessWidget {
  const AboutMovie({super.key, required this.movieDetails});
  final String movieDetails;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 7.3.w),
      child: Text(
        movieDetails,
        style: context.reg12.getColorByKey(ColorKey.reverseColor),
      ),
    );
  }
}
