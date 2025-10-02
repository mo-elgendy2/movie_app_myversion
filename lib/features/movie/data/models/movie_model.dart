import '../../../../core/constants/model_key.dart';

class MovieModel {
  final bool adult;
  final String? backdropPath;
  final int id;
  final String title;
  final String originalLanguage;
  final String originalTitle;
  final String overview;
  final double popularity;
  final String? posterPath;
  final List<int> genreIds;
  final String releaseDate;
  final bool video;
  final double voteAverage;
  final int voteCount;

  MovieModel({
    required this.adult,
    this.backdropPath,
    required this.genreIds,
    required this.id,
    required this.originalLanguage,
    required this.originalTitle,
    required this.overview,
    required this.popularity,
    this.posterPath,
    required this.releaseDate,
    required this.title,
    required this.video,
    required this.voteAverage,
    required this.voteCount,
  });

  factory MovieModel.fromJson(Map<String, dynamic> json) {
    return MovieModel(
      adult: json[ModelKey.adult],
      backdropPath: json[ModelKey.backdropPath],
      genreIds: List<int>.from(json[ModelKey.genreIds]),
      id: json[ModelKey.id],
      originalLanguage: json[ModelKey.originalLang],
      originalTitle: json[ModelKey.originalTitle],
      overview: json[ModelKey.overview],
      popularity: (json[ModelKey.popularity] as num).toDouble(),
      posterPath: json[ModelKey.posterPath],
      releaseDate: json[ModelKey.releaseDate],
      title: json[ModelKey.title],
      video: json[ModelKey.video],
      voteAverage: (json[ModelKey.voteAverage] as num).toDouble(),
      voteCount: json[ModelKey.voteCount],
    );
  }
}

class Dates {
  final String maximum;
  final String minimum;

  Dates({required this.maximum, required this.minimum});

  factory Dates.fromJson(Map<String, dynamic> json) {
    return Dates(
      maximum: json[ModelKey.maximum],
      minimum: json[ModelKey.minimum],
    );
  }
}
