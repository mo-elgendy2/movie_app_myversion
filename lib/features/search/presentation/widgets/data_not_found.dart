import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/string_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';

class DataNotFound extends StatelessWidget {
  const DataNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            'no_results1'.png,
            width: 144,
            height: 144,
          ),
          Text(
            softWrap: true,
            overflow: TextOverflow.visible,
            "We Are Sorry, We Can Not Find The Movie :(",
            style: context.semiB16.getColorByKey(ColorKey.reverseColor),
          ),
          Text(
            "Find your movie by Type title",
            style: context.med12.getColorByKey(ColorKey.lightColor),
          ),
        ],
      ),
    );
  }
}
