import 'dart:developer';

import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bounceable/flutter_bounceable.dart';
import 'package:news_app/core/theme_manager/color_pallete.dart';

class CustomDrawerView extends StatefulWidget {
  const CustomDrawerView({super.key, required this.onTap});
  final Function onTap;
  @override
  State<CustomDrawerView> createState() => _CustomDrawerViewState();
}

class _CustomDrawerViewState extends State<CustomDrawerView> {
  List<String> languageList = ["English", "عربي"];
  List<String> themeList = ["Light", "Dark"];

  @override
  Widget build(BuildContext context) {
    var theme = Theme.of(context);
    return Container(
      width: 289,
      color: Colors.white,
      child: Column(
        children: [
          SizedBox(
            height: 166,
            child: Center(
              child: Text(
                "News App",
                style: theme.textTheme.headlineSmall!.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          Expanded(
            child: Container(
              color: ColorPallete.darkBackgroundColor,
              padding: EdgeInsetsGeometry.all(16),
              child: Column(
                children: [
                  Bounceable(
                    onTap: (){
                      widget.onTap();
                    },
                    child: Row(
                      spacing: 8,
                      children: [
                        Icon(Icons.home_filled, color: Colors.white),
                        Text(
                          "Go To Home",
                          style: theme.textTheme.headlineSmall!.copyWith(
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  Divider(color: Colors.white),
                  SizedBox(height: 24),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.format_paint_outlined, color: Colors.white),
                      Text(
                        "Theme",
                        style: theme.textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  CustomDropdown<String>(
                    hintText: "choose theme",
                    initialItem: themeList[1],
                    items: themeList,
                    onChanged: (value) {
                      log('changing value to: $value');
                    },
                    decoration: CustomDropdownDecoration(
                      closedFillColor: Colors.transparent,
                      closedBorder: Border.all(color: Colors.white, width: 2),
                      closedSuffixIcon: Icon(Icons.arrow_drop_down_rounded, color: Colors.white,size: 30,),
                      headerStyle: theme.textTheme.headlineSmall!.copyWith(color: Colors.white),
                      listItemStyle: theme.textTheme.headlineSmall,
                    ),
                  ),
                  SizedBox(height: 24),
                  Divider(color: Colors.white),
                  SizedBox(height: 24),
                  Row(
                    spacing: 8,
                    children: [
                      Icon(Icons.public, color: Colors.white),
                      Text(
                        "Theme",
                        style: theme.textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 8),
                  CustomDropdown<String>(
                    hintText: "choose Language",
                    initialItem: languageList[0],
                    items: languageList,
                    onChanged: (value) {
                      log('changing value to: $value');
                    },
                    decoration: CustomDropdownDecoration(
                      closedFillColor: Colors.transparent,
                      closedBorder: Border.all(color: Colors.white, width: 2),
                      closedSuffixIcon: Icon(Icons.arrow_drop_down_rounded, color: Colors.white,size: 30,),
                      headerStyle: theme.textTheme.headlineSmall!.copyWith(color: Colors.white),
                      listItemStyle: theme.textTheme.headlineSmall,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
