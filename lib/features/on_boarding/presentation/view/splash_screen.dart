import 'package:flutter/material.dart';
import 'package:movie_app/core/app_settings/routes.dart';
import 'package:movie_app/core/extensions/string_extension.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(
      Duration(seconds: 2),
    );
    Navigator.pushReplacementNamed(context, MyScreens.tabScreen);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Image.asset(
          'popcorn1'.png,
          width: 189,
          height: 189,
        ),
      ),
    );
  }
}
