import 'package:flutter/material.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';

import '../responsive/device_screen_info.dart';

Color getColor(String colorKey) {
  bool isDark = DeviceScreenInfo.deviceBrightness == Brightness.dark;
  return (isDark ? darkModeColor[colorKey] : lightModeColor[colorKey]) ??
      Colors.transparent;
}
