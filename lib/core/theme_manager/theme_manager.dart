import 'package:flutter/material.dart';

import 'color_pallete.dart';

abstract class ThemeManager{
  static ThemeData lightTheme= ThemeData(
      primaryColor: ColorPallete.primaryColor,
      scaffoldBackgroundColor: ColorPallete.lightBackgroundColor,
      appBarTheme: AppBarTheme(
          backgroundColor: Colors.transparent,
          iconTheme: IconThemeData(
            color: ColorPallete.primaryColor,
            size: 35
          ),
          titleTextStyle: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w500,
            color:ColorPallete.primaryColor,
          )
      ),
      textTheme: TextTheme(
        headlineSmall: TextStyle(
            color: ColorPallete.primaryColor,
            fontWeight: FontWeight.w500,
            fontSize: 24,
            fontFamily: "Inter"
        ),
        bodyLarge: TextStyle(
            color: ColorPallete.primaryColor,
            fontWeight: FontWeight.w500,
            fontSize: 20,
            fontFamily: "Inter"
        ),
        bodyMedium: TextStyle(
            color: ColorPallete.primaryColor,
            fontWeight: FontWeight.w500,
            fontSize: 16,
            fontFamily: "Inter"
        ),
        bodySmall: TextStyle(
            color: ColorPallete.generalGrey,
            fontWeight: FontWeight.w500,
            fontSize: 12,
            fontFamily: "Inter"
        ),
      )
  );
  static ThemeData darkTheme= ThemeData();
}