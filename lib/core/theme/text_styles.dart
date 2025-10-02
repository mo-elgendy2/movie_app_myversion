import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/num_extension.dart';

class TextStyles {
  TextStyles._();
  static TextStyle get reg12 =>
      TextStyle(fontSize: 4.sp, fontWeight: FontWeight.w400);

  static TextStyle get med12 => reg12.copyWith(fontWeight: FontWeight.w500);
  static TextStyle get semiB12 => reg12.copyWith(fontWeight: FontWeight.w600);

  static TextStyle get reg14 =>
      TextStyle(fontSize: 4.2.sp, fontWeight: FontWeight.w400);
  static TextStyle get med14 => reg14.copyWith(fontWeight: FontWeight.w500);

  static TextStyle get reg16 =>
      TextStyle(fontSize: 5.sp, fontWeight: FontWeight.w400);

  static TextStyle get semiB16 =>
      TextStyle(fontSize: 5.2.sp, fontWeight: FontWeight.w600);

  static TextStyle get semiB18 =>
      TextStyle(fontSize: 5.5.sp, fontWeight: FontWeight.w600);
}

// context.reg14.getColorByKey(ColorKey.reverseColor),
// context.reg14.getColorByKey(ColorKey.lightColor)
