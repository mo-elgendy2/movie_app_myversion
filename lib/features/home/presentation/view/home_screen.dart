import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:movie_app/core/components/widgets/custom_search_bar.dart';
import 'package:movie_app/core/constants/word_key.dart';
import 'package:movie_app/core/di/di.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';
import 'package:movie_app/features/home/presentation/controller/get_now_playing_movies/get_now_playing_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_popular_movies/get_popular_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_top_rated_movies/get_top_rated_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_trending_movies/slider_controller_cubit.dart';
import 'package:movie_app/features/home/presentation/controller/get_upcoming_movies/get_upcoming_movies_cubit.dart';
import 'package:movie_app/features/home/presentation/widgets/display_movies.dart';
import 'package:movie_app/features/home/presentation/widgets/movie_tabs.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, this.onTap});
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return BlocProvider<SliderControllerCubit>(
      child: HomeScreenAfterInitialize(
        onTap: onTap,
      ),
      create: (context) => getIt<SliderControllerCubit>(),
    );
  }
}

class HomeScreenAfterInitialize extends StatefulWidget {
  const HomeScreenAfterInitialize({super.key, this.onTap});
  final void Function()? onTap;

  @override
  State<HomeScreenAfterInitialize> createState() =>
      _HomeScreenAfterInitializeState();
}

class _HomeScreenAfterInitializeState extends State<HomeScreenAfterInitialize>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 4, vsync: this);
    context.read<SliderControllerCubit>().getMoviesPoster();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            WordKey.searchHint.tr(),
            style: context.semiB18.getColorByKey(
              ColorKey.reverseColor,
            ),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: NestedScrollView(
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              ///* searchBar
              SliverToBoxAdapter(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(vertical: 2.5.h),
                      child:
                          CustomSearchBar(readOnly: true, onTap: widget.onTap),
                    ),
                    DisplayMovies(),
                  ],
                ),
              ),

              SliverAppBar(
                shadowColor: Colors.transparent,
                surfaceTintColor: Colors.transparent,
                elevation: 0,
                bottom: TabBar(
                  physics: BouncingScrollPhysics(),
                  tabAlignment: TabAlignment.start,
                  padding: EdgeInsets.only(bottom: 20),
                  controller: tabController,
                  isScrollable: true,
                  indicatorColor: getColor(ColorKey.lightColor),
                  labelColor: getColor(ColorKey.reverseColor),
                  tabs: [
                    Tab(
                        child: Text(
                      WordKey.nowPlaying.tr(),
                      style: context.med14,
                    )),
                    Tab(
                        child: Text(
                      WordKey.upcoming.tr(),
                      style: context.med14,
                    )),
                    Tab(
                        child: Text(
                      WordKey.topRated.tr(),
                      style: context.med14,
                    )),
                    Tab(
                        child: Text(
                      WordKey.popular.tr(),
                      style: context.med14,
                    )),
                  ],
                ),
              ),
            ],
            body: MultiBlocProvider(
              providers: [
                BlocProvider(
                  create: (context) => getIt<GetNowPlayingMoviesCubit>(),
                ),
                BlocProvider(
                  create: (context) => getIt<GetPopularMoviesCubit>(),
                ),
                BlocProvider(
                  create: (context) => getIt<GetTopRatedMoviesCubit>(),
                ),
                BlocProvider(
                  create: (context) => getIt<GetUpcomingMoviesCubit>(),
                ),
              ],
              child: MovieTabs(tabController: tabController),
            ),
          ),
        ),
      ),
    );
  }
}
