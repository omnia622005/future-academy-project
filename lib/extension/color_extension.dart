import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/theme/color_theme.dart';


class CustomColors {
  CustomColors._({
    required this.appbarColor,
    required this.menuIconColor,
    required this.menuTextColor,
  });

  final Color appbarColor;
  final Color menuIconColor;
  final Color menuTextColor;

  factory CustomColors._light() {
    return CustomColors._(
      appbarColor:   AppColor.darkPrimary,
      menuIconColor: Colors.grey[700]!,
      menuTextColor: Colors.black87,
    );
  }

  factory CustomColors._dark() {
    return CustomColors._(
      appbarColor:    AppColor.bgColorDark,
      menuIconColor: Colors.white70,
      menuTextColor: Colors.white,
    );
  }
}

extension CustomColorsExtension on ThemeData {
  CustomColors get customColors {
    if (brightness == Brightness.dark) return CustomColors._dark();
    return CustomColors._light();
  }
}
