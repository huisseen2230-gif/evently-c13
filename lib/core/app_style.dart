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
        onPrimaryContainer: ColorManager.darkSecondary,
        onSecondaryContainer: ColorManager.lightTextFieldBorder,
        onPrimary: Colors.white,
      ),
      appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
          color: Colors.black
        ),
        backgroundColor: Colors.transparent,
        centerTitle: true ,
        scrolledUnderElevation: 0,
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
          ),
        headlineSmall: TextStyle(
          fontWeight: FontWeight.w400,
          color: ColorManager.lightSecondary,
          fontSize: 30
        ),
        bodySmall: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w500,
          color: ColorManager.lightTextFieldBorder,
        ),
        headlineMedium: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 24 ,
            color: ColorManager.background,
          ),
        displaySmall: TextStyle(
         fontWeight: FontWeight.w700,
         fontSize: 14,
         color: Colors.black
        )

      ),
      dividerTheme: DividerThemeData(
          color: ColorManager.lightPrimary
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(
              color: ColorManager.lightPrimary
            )
          )
        )
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ColorManager.lightPrimary,
        type: BottomNavigationBarType.fixed,
        selectedLabelStyle: TextStyle(
          color: Colors.white ,
          fontWeight: FontWeight.w700,
          fontSize: 12
        )
      ),
      tabBarTheme: TabBarThemeData(
        labelColor:ColorManager.lightPrimary ,
        unselectedLabelColor:Colors.white ,
      ),
  );
  static ThemeData darkTheme = ThemeData(
    fontFamily: "inter",
    scaffoldBackgroundColor: ColorManager.backgroundDark,
    colorScheme: ColorScheme.dark(
        primary: ColorManager.darkPrimary,
        secondary: ColorManager.darkSecondary,
        tertiary: ColorManager.darkTertiary,
        onPrimaryContainer: ColorManager.lightSecondary,
        onSecondaryContainer: ColorManager.darkPrimary,
        onTertiaryContainer: Colors.white,
        onPrimary: ColorManager.backgroundDark,
    ),
    appBarTheme: AppBarTheme(
      iconTheme: IconThemeData(
          color: ColorManager.darkPrimary
      ),
      backgroundColor: Colors.transparent,
      centerTitle: true ,
      scrolledUnderElevation: 0,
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
        ),
        headlineSmall: TextStyle(
              fontWeight: FontWeight.w400,
              color: ColorManager.darkPrimary,
              fontSize: 30
          ),
        bodySmall: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        headlineMedium: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 24 ,
          color: ColorManager.background,
        ),
        displaySmall: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 14,
            color: Colors.white
        )
      ),
    dividerTheme: DividerThemeData(
      color: ColorManager.darkPrimary
    ),
      outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                      color: ColorManager.lightPrimary
                  )
              )
          )
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
          backgroundColor: ColorManager.backgroundDark,
          type: BottomNavigationBarType.fixed,
          selectedLabelStyle: TextStyle(
              color: Colors.white ,
              fontWeight: FontWeight.w700,
              fontSize: 12
          ),
        unselectedLabelStyle: TextStyle(
            color: Colors.white ,
            fontWeight: FontWeight.w700,
            fontSize: 12
        )
      ),
      tabBarTheme: TabBarThemeData(
      labelColor:Colors.white ,
      unselectedLabelColor:Colors.white ,
    ),
  );
}