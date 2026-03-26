import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// App Text Styles - Centralized typography definitions
/// Based on Figma design specifications
/// Display and Headline styles use DMSans, others use Inter
class AppTextStyles {
  // Private constructor to prevent instantiation
  AppTextStyles._();

  // Font family constants
  static const String _dmSans = 'DMSans';
  static const String _inter = 'Inter';

  // Display Styles (DM Sans)
  // 24 bold, 20 semibold, 13 semibold
  static TextStyle get displayLarge => TextStyle(
    fontSize: 24.sp,
    fontWeight: FontWeight.w700,
    fontFamily: _dmSans,
  );

  static TextStyle get displayMedium => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _dmSans,
  );

  static TextStyle get displaySmall => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _dmSans,
  );

  // Headline Styles (DM Sans)
  // 20 bold, 16 bold, 14 semibold
  static TextStyle get headlineLarge => TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w700,
    fontFamily: _dmSans,
  );

  static TextStyle get headlineMedium => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    fontFamily: _dmSans,
  );

  static TextStyle get headlineSmall => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _dmSans,
  );

  // Title Styles (Inter)
  // 13 semibold, 12 medium, 10 medium
  static TextStyle get titleLarge => TextStyle(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
    fontFamily: _inter,
  );

  static TextStyle get titleMedium => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _inter,
  );

  static TextStyle get titleSmall => TextStyle(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _inter,
  );

  // Body Styles (Inter)
  // 16 regular, 14 regular, 12 regular
  static TextStyle get bodyLarge => TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _inter,
  );

  static TextStyle get bodyMedium => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _inter,
  );

  static TextStyle get bodySmall => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
    fontFamily: _inter,
  );

  // Label Styles (Inter)
  // 14 medium, 12 medium, 8 medium
  static TextStyle get labelLarge => TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _inter,
  );

  static TextStyle get labelMedium => TextStyle(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _inter,
  );

  static TextStyle get labelSmall => TextStyle(
    fontSize: 8.sp,
    fontWeight: FontWeight.w500,
    fontFamily: _inter,
  );

  /// Get the complete TextTheme
  static TextTheme get textTheme => TextTheme(
    displayLarge: displayLarge,
    displayMedium: displayMedium,
    displaySmall: displaySmall,
    headlineLarge: headlineLarge,
    headlineMedium: headlineMedium,
    headlineSmall: headlineSmall,
    titleLarge: titleLarge,
    titleMedium: titleMedium,
    titleSmall: titleSmall,
    bodyLarge: bodyLarge,
    bodyMedium: bodyMedium,
    bodySmall: bodySmall,
    labelLarge: labelLarge,
    labelMedium: labelMedium,
    labelSmall: labelSmall,
  );
}
