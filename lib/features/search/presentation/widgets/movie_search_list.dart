import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/search/presentation/widgets/movie_search_shape.dart';

class MovieSearchList extends StatelessWidget {
  const MovieSearchList({super.key, required this.movies});
  final List<MovieModel> movies;
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      separatorBuilder: (context, index) {
        return Divider(
          color: getColor(ColorKey.secondaryColor),
          endIndent: 5.w,
          indent: 5.w,
        );
      },
      itemCount: movies.length,
      itemBuilder: (context, index) {
        return MovieSearchShape(movie: movies[index]);
      },
    );
  }
}
