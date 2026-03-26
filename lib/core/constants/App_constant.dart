import 'package:flutter/material.dart';
import 'package:krp/core/utils/extensions.dart';

class AppSpacing {
  static const xs = 4.0;
  static const xxs = 6.0;
  static const sm = 8.0;
  static const md = 12.0;
  static const lg = 16.0;
  static const xl = 20.0;
  static const xxl = 24.0;
  static const xxxl = 32.0;
}

class AppRadius {
  static const r = 4.0;
}

class AppPadding {
  static const horizontal = EdgeInsets.symmetric(horizontal: AppSpacing.lg);
  static const screen = EdgeInsets.all(AppSpacing.lg);
}

class AppGradients {
  static LinearGradient cardGradient = LinearGradient(
    colors: ['#FFFBF5'.toColor(), '#EDE7EB'.toColor()],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    stops: const [0.0, 0.0769],
  );
}
