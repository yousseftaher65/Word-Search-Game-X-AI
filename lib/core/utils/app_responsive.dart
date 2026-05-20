import 'package:flutter/material.dart';

class AppBreakpoints {
  static const double mobile = 360;
  static const double tablet = 768;
  static const double desktop = 1024;
}

class AppResponsive {
  AppResponsive._();

  static Size screenSize(BuildContext context) => MediaQuery.sizeOf(context);

  static double width(BuildContext context) => screenSize(context).width;

  static double height(BuildContext context) => screenSize(context).height;

  static bool isMobile(BuildContext context) =>
      width(context) < AppBreakpoints.tablet;
  static bool isTablet(BuildContext context) =>
      width(context) >= AppBreakpoints.tablet &&
      width(context) < AppBreakpoints.desktop;
  static bool isDesktop(BuildContext context) =>
      width(context) >= AppBreakpoints.desktop;

  static double scale(BuildContext context, double size) =>
      (width(context) / 375) * size;

  static double fontScale(BuildContext context, double size) =>
      scale(context, size).clamp(size * 0.85, size * 1.3);

  static double spacing(BuildContext context, double size) =>
      scale(context, size).clamp(size, size * 1.2);

  static EdgeInsets pagePadding(BuildContext context) {
    final double left = spacing(context, 24);
    final double right = spacing(context, 32);
    final double top = spacing(context, 16);
    final double bottom = spacing(context, 16);

    return EdgeInsets.only(
      left: left,
      top: top,
      right: right,
      bottom: bottom,
    );
  }

  static T value<T>(
    BuildContext context, {
    required T mobile,
    T? tablet,
    T? desktop,
  }) {
    if (isDesktop(context)) return desktop ?? tablet ?? mobile;
    if (isTablet(context)) return tablet ?? mobile;
    return mobile;
  }
}
