import 'package:flutter/widgets.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';

class IconAndText extends StatelessWidget {
  const IconAndText(
      {super.key,
      this.spacing = 2.0,
      required this.icon,
      required this.text,
      this.colorKey = ColorKey.lightColor,
      this.textStyle,
      this.iconSize})
      : assert(textStyle == null || colorKey == ColorKey.lightColor,
            "textStyle must be null or colorKey must be ColorKey.lightColor");
  final double spacing;
  final double? iconSize;
  final IconData icon;
  final String text;
  final String colorKey;
  final TextStyle? textStyle;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: spacing,
      children: [
        Icon(
          icon,
          color: getColor(colorKey),
          size: iconSize,
        ),
        Text(
          text,
          style: textStyle ?? context.reg12.getColorByKey(colorKey),
        ),
      ],
    );
  }
}
