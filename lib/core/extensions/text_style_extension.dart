import 'package:flutter/material.dart';
import 'package:movie_app/core/utils/get_color.dart';


extension TextStyleExtension on TextStyle {
  TextStyle getColorByKey(String colorKey) {
    return copyWith(color: getColor(colorKey));
  }
}
