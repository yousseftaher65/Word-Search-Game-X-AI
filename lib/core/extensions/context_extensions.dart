import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

extension ContextExtensions on BuildContext {
  // Theme
  ThemeData get theme => Theme.of(this);
  TextTheme get textTheme => Theme.of(this).textTheme;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  // Screen size
  Size get screenSize => MediaQuery.sizeOf(this);
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;
  bool get isSmallScreen => screenWidth < 360;

  // Navigation (go_router)
  void goTo(String name, {Object? extra}) =>
      GoRouter.of(this).goNamed(name, extra: extra);
  void pushTo(String name, {Object? extra}) =>
      GoRouter.of(this).pushNamed(name, extra: extra);
  void pop() => GoRouter.of(this).pop();
  bool get canPop => GoRouter.of(this).canPop();

  // Spacing shorthand
  SizedBox verticalSpace(double height) => SizedBox(height: height);
  SizedBox horizontalSpace(double width) => SizedBox(width: width);
}