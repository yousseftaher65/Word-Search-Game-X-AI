import 'package:flutter/material.dart';

/// [WordSearchGridStyle] defines the visual contract for the grid.
/// By injecting this configuration, we follow the Open/Closed Principle
/// (OCP) - the widget is open for extension (new styles) but closed for modification.
class WordSearchGridStyle {
  final Color Function(int index) getBackgroundColor;
  final TextStyle Function(int index) getTextStyle;
  final Radius Function(int index) getRadius;

  const WordSearchGridStyle({
    required this.getBackgroundColor,
    required this.getTextStyle,
    required this.getRadius,
  });
}
