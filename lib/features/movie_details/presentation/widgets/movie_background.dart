import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/movie/data/models/movie_model.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/moive_detail_tabs/tabs_collections.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_detail_section.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/movie_header.dart';

class MovieBackground extends StatelessWidget {
  const MovieBackground({super.key, required this.movieModel});
  final MovieModel movieModel;
  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 3.h,
      children: [
        MovieHeader(movieModel: movieModel),
        Gap(6.85.h),
        MovieDetailSection(),
        Flexible(child: TabsCollections()),
      ],
    );
  }
}
