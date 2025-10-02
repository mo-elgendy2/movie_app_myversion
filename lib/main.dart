import 'dart:developer';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/app_settings/cubit_observer.dart';
import 'package:movie_app/core/app_settings/hive_init.dart';
import 'package:movie_app/core/app_settings/routes.dart';
import 'package:movie_app/core/di/di.dart' as di;
import 'package:movie_app/core/responsive/device_screen_info.dart';
import 'package:movie_app/core/theme/app_theme.dart';
import 'package:movie_app/features/watch_list/presentaion/controllers/cubit/saved_movie_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Future.wait([
    EasyLocalization.ensureInitialized(),
    InitializeHive.init(),
  ]);

  di.init();

  Bloc.observer = CubitObserver();
  runApp(EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path:
          'assets/translations', // <-- change the path of the translation files
      fallbackLocale: Locale('en'),
      child: const MyApp()));

}

class MovieApp extends StatelessWidget {
  const MovieApp({super.key});

  @override
  Widget build(BuildContext context) {
    log("Brithness = ${DeviceScreenInfo.deviceBrightness}");
    return BlocProvider(
      create: (context) => di.getIt<SavedMovieCubit>(),
      child: MaterialApp(
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        onGenerateRoute: onGenerateRoute,
        theme: LightTheme().themeData,
        darkTheme: DarkTheme().themeData,
        themeMode: ThemeMode.light,
        initialRoute: MyScreens.splashScreen,

      ),
    );
  }

  String _getLanguageName(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      default:
        return locale.languageCode;
    }
  }
}

void doNothing(X) {}
