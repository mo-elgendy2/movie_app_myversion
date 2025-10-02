import 'package:flutter/material.dart';
import 'package:movie_app/features/home/presentation/view/home_screen.dart';
import 'package:movie_app/features/on_boarding/presentation/view/splash_screen.dart';
import 'package:movie_app/features/dashboard/presentation/tabs_screen.dart';

class MyScreens {
  static const String splashScreen = '/';
  static const String homeScreen = '/home';
  static const String tabScreen = '/tabs';
}

Route<dynamic>? onGenerateRoute(RouteSettings settings) {
  switch (settings.name!) {
    case MyScreens.splashScreen:
      return MaterialPageRoute(
        builder: (context) => SplashScreen(),
      );
    case MyScreens.homeScreen:
      return MaterialPageRoute(
        builder: (context) => HomeScreen(),
      );
    case MyScreens.tabScreen:
      return MaterialPageRoute(
        builder: (context) => TabsScreen(),
      );
  }
  return null;
}
