import "dart:convert";

import "package:movie_app/core/constants/model_key.dart";

class MovieCreditsResponse {
  final int id;
  final List<Cast> cast;
  final List<Crew> crew;

  MovieCreditsResponse({
    required this.id,
    required this.cast,
    required this.crew,
  });

  factory MovieCreditsResponse.fromJson(Map<String, dynamic> json) {
    return MovieCreditsResponse(
      id: json[ModelKey.id],
      cast: (json[ModelKey.cast] as List).map((e) => Cast.fromJson(e)).toList(),
      crew: (json[ModelKey.crew] as List).map((e) => Crew.fromJson(e)).toList(),
    );
  }
}

class Cast {
  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String? profilePath;
  final int castId;
  final String character;
  final String creditId;
  final int order;

  Cast({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
    required this.castId,
    required this.character,
    required this.creditId,
    required this.order,
  });

  factory Cast.fromJson(Map<String, dynamic> json) {
    return Cast(
      adult: json[ModelKey.adult],
      gender: json[ModelKey.gender],
      id: json[ModelKey.id],
      knownForDepartment: json[ModelKey.knownForDepartment],
      name: json[ModelKey.name],
      originalName: json[ModelKey.originalName],
      popularity: (json[ModelKey.popularity] as num).toDouble(),
      profilePath: json[ModelKey.profilePath],
      castId: json[ModelKey.castId],
      character: json[ModelKey.character],
      creditId: json[ModelKey.creditId],
      order: json[ModelKey.order],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ModelKey.adult: adult,
      ModelKey.gender: gender,
      ModelKey.id: id,
      ModelKey.knownForDepartment: knownForDepartment,
      ModelKey.name: name,
      ModelKey.originalName: originalName,
      ModelKey.popularity: popularity,
      ModelKey.profilePath: profilePath,
      ModelKey.castId: castId,
      ModelKey.character: character,
      ModelKey.creditId: creditId,
      ModelKey.order: order,
    };
  }
}

class Crew {
  final bool adult;
  final int gender;
  final int id;
  final String knownForDepartment;
  final String name;
  final String originalName;
  final double popularity;
  final String? profilePath;
  final String creditId;
  final String department;
  final String job;

  Crew({
    required this.adult,
    required this.gender,
    required this.id,
    required this.knownForDepartment,
    required this.name,
    required this.originalName,
    required this.popularity,
    required this.profilePath,
    required this.creditId,
    required this.department,
    required this.job,
  });

  factory Crew.fromJson(Map<String, dynamic> json) {
    return Crew(
      adult: json[ModelKey.adult],
      gender: json[ModelKey.gender],
      id: json[ModelKey.id],
      knownForDepartment: json[ModelKey.knownForDepartment],
      name: json[ModelKey.name],
      originalName: json[ModelKey.originalName],
      popularity: (json[ModelKey.popularity] as num).toDouble(),
      profilePath: json[ModelKey.profilePath],
      creditId: json[ModelKey.creditId],
      department: json[ModelKey.department],
      job: json[ModelKey.job],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      ModelKey.adult: adult,
      ModelKey.gender: gender,
      ModelKey.id: id,
      ModelKey.knownForDepartment: knownForDepartment,
      ModelKey.name: name,
      ModelKey.originalName: originalName,
      ModelKey.popularity: popularity,
      ModelKey.profilePath: profilePath,
      ModelKey.creditId: creditId,
      ModelKey.department: department,
      ModelKey.job: job,
    };
  }
}

/// طريقة سهلة للتحويل من JSON String إلى Object
MovieCreditsResponse movieCreditsResponseFromJson(String str) =>
    MovieCreditsResponse.fromJson(json.decode(str));
