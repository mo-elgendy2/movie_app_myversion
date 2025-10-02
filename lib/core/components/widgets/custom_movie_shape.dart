import 'package:flutter/material.dart';

class CustomMovieShape extends StatelessWidget {
  const CustomMovieShape({super.key, this.onTap, required this.widget});
  final void Function()? onTap;
  final Widget widget;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadiusGeometry.circular(16),
        child: widget,
      ),
    );
  }
}
