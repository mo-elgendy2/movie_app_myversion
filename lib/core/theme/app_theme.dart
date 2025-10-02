import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/theme/text_styles.dart';
import 'package:movie_app/core/utils/get_color.dart';

abstract class AppTheme {
  Brightness get brightness;
  TextStyle get appBarTitleStyle =>
      TextStyles.semiB18.getColorByKey(ColorKey.reverseColor);
  BottomNavigationBarThemeData get bottomNavigationBarTheme =>
      BottomNavigationBarThemeData(elevation: 0);
  ThemeData get themeData => ThemeData(
      brightness: brightness,
      scaffoldBackgroundColor: getColor(ColorKey.primaryColor),
      appBarTheme: AppBarTheme(
        backgroundColor: getColor(ColorKey.primaryColor),
        centerTitle: true,
        titleTextStyle: appBarTitleStyle,
      ));
}

class LightTheme extends AppTheme {
  @override
  Brightness get brightness => Brightness.light;
}

class DarkTheme extends AppTheme {
  @override
  Brightness get brightness => Brightness.dark;
}
