
import 'package:flutter/material.dart';

import 'color_theme.dart';

ThemeData darkTheme() {
  return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
          seedColor: AppColor.darkPrimary,
          primary: AppColor.darkPrimary,
          onPrimary:Colors.white70,
          brightness: Brightness.dark,
          surface: Colors.black87,
          secondary:Colors.black ,
          onSecondary:Colors.white  ,


      ),
      scaffoldBackgroundColor:  Colors.black87,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColor.bgColorDark,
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
