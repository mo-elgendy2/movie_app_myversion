import 'package:hive_flutter/hive_flutter.dart';
import 'package:movie_app/features/movie_details/data/models/movie_detail_model.dart';

class MovieDetailModelAdapter extends TypeAdapter<MovieDetailModel> {
  @override
  MovieDetailModel read(BinaryReader reader) {
    return MovieDetailModel(
        adult: reader.readBool(),
        backdropPath: reader.readString(),
        id: reader.readInt(),
        title: reader.readString(),
        originalTitle: reader.readString(),
        overview: reader.readString(),
        posterPath: reader.readString(),
        originalLanguage: reader.readString(),
        popularity: reader.readDouble(),
        releaseDate: reader.readString(),
        video: reader.readBool(),
        voteAverage: reader.readDouble(),
        voteCount: reader.readInt(),
        runtime: reader.readInt(),
        status: reader.readString(),
        tagline: reader.readString());
  }

  @override
  int get typeId => 0;

  @override
  void write(BinaryWriter writer, MovieDetailModel obj) {
    writer.writeBool(obj.adult);
    writer.writeString(obj.backdropPath);
    writer.writeInt(obj.id);
    writer.writeString(obj.title);
    writer.writeString(obj.originalTitle);
    writer.writeString(obj.overview);
    writer.writeString(obj.posterPath);
    writer.writeString(obj.originalLanguage);
    writer.writeDouble(obj.popularity);
    writer.writeString(obj.releaseDate);
    writer.writeBool(obj.video);
    writer.writeDouble(obj.voteAverage);
    writer.writeInt(obj.voteCount);
    writer.writeInt(obj.runtime);
    writer.writeString(obj.status);
    writer.writeString(obj.tagline);
  }
}
