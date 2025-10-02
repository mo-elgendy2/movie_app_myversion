import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/features/movie_details/data/models/movie_reviews_model.dart';

class CustomReviewShape extends StatelessWidget {
  const CustomReviewShape({super.key, required this.model});
  final MovieReviewModel model;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 3.w,
      children: [
        Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          spacing: 1.h,
          children: [
            ClipRRect(
              borderRadius: BorderRadiusGeometry.circular(20),
              child: Image.network(
                model.authorDetails.avatarPath != null
                    ? '${NetworkConstants.imageUrl}${model.authorDetails.avatarPath}'
                    : 'https://media.istockphoto.com/id/1726213993/vector/default-avatar-profile-placeholder-abstract-vector-silhouette-element.jpg?s=612x612&w=0&k=20&c=nYlk0j076CBZ5xGCCaVXtISYGK2SzXRwuQBXPkfmMX4=',
                width: 44,
                height: 44,
                fit: BoxFit.cover,
              ),
            ),
            Text(
              model.authorDetails.rating != null
                  ? model.authorDetails.rating!.toStringAsFixed(1)
                  : 'null',
              style: context.med12.getColorByKey(ColorKey.thirdColor),
            ),
          ],
        ),
        Flexible(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: .5.h,
            children: [
              Text(
                model.author,
                style: context.med12.getColorByKey(ColorKey.reverseColor),
              ),
              Text(model.content,
                  softWrap: true,
                  style: context.reg12.getColorByKey(ColorKey.lightColor)),
            ],
          ),
        )
      ],
    );
  }
}
