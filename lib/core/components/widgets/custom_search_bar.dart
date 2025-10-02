import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:movie_app/core/constants/word_key.dart';
import 'package:movie_app/core/extensions/context_extension.dart';
import 'package:movie_app/core/extensions/text_style_extension.dart';
import 'package:movie_app/core/theme/colors/color_key.dart';
import 'package:movie_app/core/utils/get_color.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar(
      {super.key,
      this.controller,
      this.onTap,
      this.readOnly = false,
      this.onChanged});
  final TextEditingController? controller;
  final void Function()? onTap;
  final bool readOnly;
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      onTap: onTap,
      readOnly: readOnly,
      onChanged: onChanged,
      style: context.reg14.getColorByKey(ColorKey.reverseColor),
      decoration: InputDecoration(
          isDense: true,
          fillColor: getColor(ColorKey.secondaryColor),
          filled: true,
          hint: Text(
            WordKey.search.tr(),
            style: context.reg14.getColorByKey(ColorKey.lightColor),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16),
            borderSide: BorderSide.none,
          ),
          suffix: Icon(
            Icons.search,
            color: getColor(ColorKey.lightColor),
          )),
    );
  }
}
