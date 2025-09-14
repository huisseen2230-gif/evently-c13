import 'package:evently/core/color_manger.dart';
import 'package:flutter/material.dart';

class AppStyle{
  static ThemeData lightTheme =  ThemeData(
    fontFamily: "inter",
      scaffoldBackgroundColor: ColorManager.background,
      colorScheme: ColorScheme.light(
        primary: ColorManager.lightPrimary,
        secondary: ColorManager.lightSecondary,
        tertiary: ColorManager.lightTertiary,
          onPrimaryContainer: ColorManager.darkSecondary
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        centerTitle: true ,
      ),
      textTheme: TextTheme(
        titleMedium: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20 ,
          color: ColorManager.lightPrimary,
        ),
        titleSmall: TextStyle(
          fontSize: 16 ,
          fontWeight: FontWeight.w500 ,
          color: ColorManager.lightSecondary
        ),
        labelLarge: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          )
      )
  );
  static ThemeData darkTheme = ThemeData(
    fontFamily: "inter",
    scaffoldBackgroundColor: ColorManager.backgroundDark,
    colorScheme: ColorScheme.dark(
        primary: ColorManager.darkPrimary,
        secondary: ColorManager.darkSecondary,
        tertiary: ColorManager.darkTertiary,
        onPrimaryContainer: ColorManager.lightSecondary,
    ),
    appBarTheme: AppBarTheme(
      backgroundColor: Colors.transparent,
      centerTitle: true ,
    ),
      textTheme: TextTheme(
        titleMedium: TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20 ,
          color: ColorManager.darkPrimary,
        ),
        titleSmall: TextStyle(
            fontSize: 16 ,
            fontWeight: FontWeight.w500 ,
            color: ColorManager.darkSecondary ,
        ),
        labelLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w500,
          color: Colors.white,
        )
      )
  );
}