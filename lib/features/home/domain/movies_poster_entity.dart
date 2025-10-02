// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../../core/constants/model_key.dart';

class MoviesPosterEntity {
  final List<String> imagesUrl;
  MoviesPosterEntity({
    required this.imagesUrl,
  });

  factory MoviesPosterEntity.fromMap(Map<String, dynamic> data) {
    final List results = data[ModelKey.results];
    final List<String> posters = results.map(
      (movieJson) {
        return movieJson[ModelKey.posterPath] as String;
      },
    ).toList();
    return MoviesPosterEntity(
      imagesUrl: posters,
    );
  }

  factory MoviesPosterEntity.fromJson(String source) =>
      MoviesPosterEntity.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'MoviesPosterEntity(imagesUrl: $imagesUrl)';

  @override
  bool operator ==(covariant MoviesPosterEntity other) {
    if (identical(this, other)) return true;

    return listEquals(other.imagesUrl, imagesUrl);
  }

  @override
  int get hashCode => imagesUrl.hashCode;
}
