import 'dart:convert';

import 'package:movie_app/core/constants/model_key.dart';

class MovieReviewsResponse {
  final int id;
  final int page;
  final List<MovieReviewModel> results;
  final int totalPages;
  final int totalResults;

  MovieReviewsResponse({
    required this.id,
    required this.page,
    required this.results,
    required this.totalPages,
    required this.totalResults,
  });

  factory MovieReviewsResponse.fromMap(Map<String, dynamic> map) {
    return MovieReviewsResponse(
      id: map[ModelKey.id] as int,
      page: map[ModelKey.page] as int,
      results: List<MovieReviewModel>.from(
        (map[ModelKey.results] as List<dynamic>).map(
          (x) => MovieReviewModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
      totalPages: map[ModelKey.totalPages] as int,
      totalResults: map[ModelKey.totalResults] as int,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ModelKey.id: id,
      ModelKey.page: page,
      ModelKey.results: results.map((x) => x.toMap()).toList(),
      ModelKey.totalPages: totalPages,
      ModelKey.totalResults: totalResults,
    };
  }

  factory MovieReviewsResponse.fromJson(String source) =>
      MovieReviewsResponse.fromMap(json.decode(source));

  String toJson() => json.encode(toMap());
}

class MovieReviewModel {
  final String author;
  final AuthorDetails authorDetails;
  final String content;
  final String createdAt;
  final String id;
  final String updatedAt;
  final String url;

  MovieReviewModel({
    required this.author,
    required this.authorDetails,
    required this.content,
    required this.createdAt,
    required this.id,
    required this.updatedAt,
    required this.url,
  });

  factory MovieReviewModel.fromMap(Map<String, dynamic> map) {
    return MovieReviewModel(
      author: map[ModelKey.author] ?? "",
      authorDetails: AuthorDetails.fromMap(
          map[ModelKey.authorDetails] as Map<String, dynamic>),
      content: map[ModelKey.content] ?? "",
      createdAt: map[ModelKey.createdAt] ?? "",
      id: map[ModelKey.id] ?? "",
      updatedAt: map[ModelKey.updatedAt] ?? "",
      url: map[ModelKey.url] ?? "",
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ModelKey.author: author,
      ModelKey.authorDetails: authorDetails.toMap(),
      ModelKey.content: content,
      ModelKey.createdAt: createdAt,
      ModelKey.id: id,
      ModelKey.updatedAt: updatedAt,
      ModelKey.url: url,
    };
  }

  factory MovieReviewModel.fromJson(String source) =>
      MovieReviewModel.fromMap(json.decode(source));

  String toJson() => json.encode(toMap());
}

class AuthorDetails {
  final String name;
  final String username;
  final String? avatarPath;
  final double? rating;

  AuthorDetails({
    required this.name,
    required this.username,
    this.avatarPath,
    this.rating,
  });

  factory AuthorDetails.fromMap(Map<String, dynamic> map) {
    return AuthorDetails(
      name: map[ModelKey.name] ?? "",
      username: map[ModelKey.username] ?? "",
      avatarPath: map[ModelKey.avatarPath],
      rating: map[ModelKey.rating] != null
          ? (map[ModelKey.rating] as num).toDouble()
          : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ModelKey.name: name,
      ModelKey.username: username,
      ModelKey.avatarPath: avatarPath,
      ModelKey.rating: rating,
    };
  }

  factory AuthorDetails.fromJson(String source) =>
      AuthorDetails.fromMap(json.decode(source));

  String toJson() => json.encode(toMap());
}
