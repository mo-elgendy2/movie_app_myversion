import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';
import 'package:movie_app/features/watch_list/data/models/movie__detail_model_adapter.dart';
import 'package:path_provider/path_provider.dart';

enum Boxes { savedBox }

class InitializeHive {
  InitializeHive._();
  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    await Hive.initFlutter(dir.path);

    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(MovieDetailModelAdapter());
    }
    await openBox();
  }

  static Future<void> openBox() async {
    if (!Hive.isBoxOpen(Boxes.savedBox.name)) {
      await Hive.openBox<MovieDetailModel>(Boxes.savedBox.name);
    }
  }
}
