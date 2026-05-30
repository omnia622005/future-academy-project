
import 'package:flutter/material.dart';

import 'color_extension.dart';

extension Extension on BuildContext{
bool get isDark {
  return Theme.of(this).brightness == Brightness.dark;
}
CustomColors get customColors => Theme.of(this).customColors;


}