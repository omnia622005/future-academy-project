
import 'package:flutter/material.dart';

import 'color_theme.dart';

ThemeData lightTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.fromSeed(
        seedColor: AppColor.lightPrimary,
        primary: AppColor.lightPrimary,
        brightness: Brightness.light,
        onPrimary: Colors.black,
        secondary:Colors.white ,
        onSecondary:Colors.white  ,
        surface: Colors.black87,

    ),

    scaffoldBackgroundColor: Colors.white,
    appBarTheme: const AppBarTheme(
      backgroundColor:  AppColor.lightPrimary,
      foregroundColor: Colors.white,
      centerTitle: true,
      elevation: 0,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(style: ElevatedButton.styleFrom(
        backgroundColor: AppColor.darkPrimary,
        minimumSize: Size(300, 40)
    )),
      inputDecorationTheme: InputDecorationTheme(
        fillColor: AppColor.bgColorButton,
        filled: true,

        hintStyle: TextStyle(color:Colors.black87),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.grey),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Colors.grey),
        ),

      )
  );
}
