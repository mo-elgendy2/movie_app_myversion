import '../../../../core/constants/model_key.dart';

class MovieDetailModel {
  final bool adult;
  final String backdropPath;
  final int id;
  final String title;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String posterPath;
  final String releaseDate;
  final bool video;
  final double voteAverage;
  final int voteCount;
  final int runtime;
  final String status;
  final String tagline;

  MovieDetailModel({
    required this.adult,
    required this.backdropPath,
    required this.id,
    required this.title,
    required this.originalTitle,
    required this.overview,
    required this.posterPath,
    required this.originalLanguage,
    required this.popularity,
    required this.releaseDate,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
    required this.runtime,
    required this.status,
    required this.tagline,
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      adult: json[ModelKey.adult] ?? false,
      backdropPath: json[ModelKey.backdropPath] ?? '',
      id: json[ModelKey.id] ?? 0,
      title: json[ModelKey.title] ?? '',
      originalTitle: json[ModelKey.originalTitle] ?? '',
      overview: json[ModelKey.overview] ?? '',
      posterPath: json[ModelKey.posterPath] ?? '',
      originalLanguage: json[ModelKey.originalLang] ?? '',
      popularity: (json[ModelKey.popularity] ?? 0).toDouble(),
      releaseDate: json[ModelKey.releaseDate] ?? '',
      video: json[ModelKey.video] ?? false,
      voteAverage: (json[ModelKey.voteAverage] ?? 0).toDouble(),
      voteCount: json[ModelKey.voteCount] ?? 0,
      runtime: json[ModelKey.runtime] ?? 0,
      status: json[ModelKey.status] ?? '',
      tagline: json[ModelKey.tagline] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ModelKey.adult: adult,
      ModelKey.backdropPath: backdropPath,
      ModelKey.id: id,
      ModelKey.title: title,
      ModelKey.originalTitle: originalTitle,
      ModelKey.overview: overview,
      ModelKey.posterPath: posterPath,
      ModelKey.originalLang: originalLanguage,
      ModelKey.popularity: popularity,
      ModelKey.releaseDate: releaseDate,
      ModelKey.video: video,
      ModelKey.voteAverage: voteAverage,
      ModelKey.voteCount: voteCount,
      ModelKey.runtime: runtime,
      ModelKey.status: status,
      ModelKey.tagline: tagline,
    };
  }
}
