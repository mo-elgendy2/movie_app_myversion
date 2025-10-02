import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/moive_detail_tabs/movie_details_tab_views.dart';
import 'package:movie_app/features/movie_details/presentation/widgets/moive_detail_tabs/movie_details_tabs.dart';

class TabsCollections extends StatefulWidget {
  const TabsCollections({super.key});

  @override
  State<TabsCollections> createState() => _TabsCollectionsState();
}

class _TabsCollectionsState extends State<TabsCollections>
    with SingleTickerProviderStateMixin {
  late TabController tabController;
  @override
  void initState() {
    super.initState();
    tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        MovieDetailsTabs(tabController: tabController),
        Gap(3.h),
        Expanded(
            child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 7.3.w),
          child: MovieDetailsTabViews(tabController: tabController),
        )),
      ],
    );
  }
}
