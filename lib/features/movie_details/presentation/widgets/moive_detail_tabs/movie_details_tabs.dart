import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/num_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';

class MovieDetailsTabs extends StatelessWidget {
  const MovieDetailsTabs({super.key, required this.tabController});
  final TabController tabController;
  @override
  Widget build(BuildContext context) {
    return TabBar(
        // labelPadding: EdgeInsets.only(right: 8.w),
        // padding: EdgeInsets.only(right: 5.w),
        // tabAlignment: TabAlignment.startOffset,
        // isScrollable: true,

        // splashBorderRadius: BorderRadius.vertical(top: Radius.circular(10)),
        labelStyle: context.med14.getColorByKey(ColorKey.reverseColor),
        unselectedLabelStyle: context.reg14,
        dividerColor: Colors.transparent,
        indicator: BoxDecoration(),
        indicatorColor: getColor(ColorKey.secondaryColor),
        indicatorWeight: 1.5.w,
        controller: tabController,
        tabs: [
          CustomTab(title: "About Movie"),
          CustomTab(title: "Reviews"),
          CustomTab(title: "Cast")
        ]);
  }
}

class CustomTab extends StatelessWidget {
  const CustomTab({super.key, required this.title});
  final String title;
  @override
  Widget build(BuildContext context) {
    return Tab(
      child: Text(
        title,
        style: context.med14.getColorByKey(ColorKey.reverseColor),
      ),
    );
  }
}
