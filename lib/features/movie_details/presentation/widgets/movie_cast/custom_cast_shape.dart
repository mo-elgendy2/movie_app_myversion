import 'package:flutter/widgets.dart';
import 'package:movie_app/core/constants/network_constants.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';

class CustomCastShape extends StatelessWidget {
  const CustomCastShape(
      {super.key, required this.imagePath, required this.name});
  final String? imagePath;
  final String name;
  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(50),
          child: Image.network(
            imagePath != null
                ? "${NetworkConstants.imageUrl}$imagePath "
                : "https://avatars.githubusercontent.com/u/35440139?v=4",
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        Text(
          name,
          style: context.med12.getColorByKey(ColorKey.reverseColor),
        ),
      ],
    );
  }
}
