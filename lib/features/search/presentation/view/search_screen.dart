import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/components/widgets/custom_search_bar.dart';
import 'package:movie_app/core/constants/language_enum.dart';
import 'package:movie_app/core/di/di.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';
import 'package:movie_app/features/search/presentation/controllers/cubit/get_filterd_movies_cubit.dart';
import 'package:movie_app/features/search/presentation/widgets/movie_search_bloc_builder.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<GetFilteredMovieCubit>(
      create: (context) => getIt<GetFilteredMovieCubit>(),
      child: SearchScreenWrapper(),
    );
  }
}

class SearchScreenWrapper extends StatelessWidget {
  const SearchScreenWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Gap(6.2.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox.shrink(),
            Text(
              "Search",
              style: context.semiB16.getColorByKey(ColorKey.reverseColor),
            ),
            IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.info_outline,
                  color: getColor(ColorKey.reverseColor),
                  size: 36,
                ))
          ],
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 2.5.h, horizontal: 4.w),
          child: CustomSearchBar(
            onChanged: (p0) async {
              await context.read<GetFilteredMovieCubit>().getFilteredMovie(
                  movieSubName: p0, language: LanguageEnum.en);
            },
          ),
        ),
        Expanded(child: MovieSearchBlocBuilder()),
      ],
    );
  }
}
