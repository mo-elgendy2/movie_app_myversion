import 'package:movie_app/core/constants/model_key.dart';

import '../../../movie/data/models/movie_model.dart';

class MoviesResponseModel {
  final Dates? dates;
  final int page;
  final List<MovieModel> results;
  final int totalPages;
  final int totalResults;

  MoviesResponseModel({
    required this.dates,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MoviesResponseModel.fromJson(Map<String, dynamic> json) {
    return MoviesResponseModel(
      dates: json[ModelKey.dates] != null
          ? Dates.fromJson(json[ModelKey.dates])
          : null,
      page: json[ModelKey.page],
      results: (json[ModelKey.results] as List)
          .map((item) => MovieModel.fromJson(item))
          .toList(),
      totalPages: json[ModelKey.totalPages],
      totalResults: json[ModelKey.totalResults],
    );
  }
}
