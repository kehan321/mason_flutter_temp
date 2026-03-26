import 'package:flutter/material.dart';
import 'package:krp/core/utils/extensions.dart';

class AppColors {
  AppColors._();
  static Color primary = '#C0217B'.toColor();
  static Color headingText = '#254E52'.toColor();
  static Color bodyTextGrey = '#535353'.toColor();
  static Color bodyTextBlack = '#000000'.toColor();
  static Color bodyTextWhite = '#FFFFFF'.toColor();
  static Color borderDark = '#000001'.toColor();
  static Color background = '#F5F5F5'.toColor();
  static Color error = '#FF0000'.toColor();
  // static Color success = Color(0xFF00FF00);

  static ColorScheme lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: primary,
    onPrimary: bodyTextWhite,
    secondary: headingText,
    onSecondary: bodyTextWhite,
    surface: background,
    onSurface: bodyTextBlack,
    error: error,
    onError: bodyTextWhite,
    outline: borderDark,
  );

  static ColorScheme darkColorScheme = ColorScheme.fromSeed(
    seedColor: primary,
    brightness: Brightness.dark,
  );
}
