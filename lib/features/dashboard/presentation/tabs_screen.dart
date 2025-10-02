import 'package:flutter/material.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';
import 'package:movie_app/features/home/presentation/view/home_screen.dart';
import 'package:movie_app/features/search/presentation/view/search_screen.dart';

import '../../watch_list/presentaion/view/watch_list_screen.dart';

class TabsScreen extends StatefulWidget {
  const TabsScreen({super.key, this.initIndex});
  final int? initIndex;
  @override
  State<TabsScreen> createState() => _TabsScreenState();
}

class _TabsScreenState extends State<TabsScreen> {
  late int currentIndex;
  @override
  void initState() {
    super.initState();
    currentIndex = widget.initIndex ?? 0;
  }

  @override
  Widget build(BuildContext context) {
    Widget body({required int indexNo}) {
      List<Widget> screens = [
        HomeScreen(
          onTap: () {
            setState(() {
              currentIndex = 1;
            });
          },
        ),
        SearchScreen(),
        WatchListScreen()
      ];
      return screens[indexNo];
    }

    return Scaffold(
      body: body(indexNo: currentIndex),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
            border:
                Border(top: BorderSide(color: getColor(ColorKey.thirdColor)))),
        child: BottomNavigationBar(
            elevation: 0,
            selectedItemColor: getColor(ColorKey.thirdColor),
            selectedLabelStyle:
                context.med12.getColorByKey(ColorKey.thirdColor),
            unselectedItemColor: getColor(ColorKey.lightColor),
            onTap: (newIndex) {
              setState(() {
                currentIndex = newIndex;
              });
            },
            backgroundColor: getColor(ColorKey.primaryColor),
            currentIndex: currentIndex,
            items: [
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                label: "Home",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.search_outlined),
                label: "Search",
              ),
              BottomNavigationBarItem(
                icon: Icon(Icons.bookmark_outline),
                label: "Watch list",
              ),
            ]),
      ),
    );
  }
}
