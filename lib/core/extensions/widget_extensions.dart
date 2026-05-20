import 'package:flutter/material.dart';

extension WidgetExtensions on Widget {
  Widget padAll(double value) =>
      Padding(padding: EdgeInsets.all(value), child: this);
  Widget padHorizontal(double value) =>
      Padding(padding: EdgeInsets.symmetric(horizontal: value), child: this);
  Widget padVertical(double value) =>
      Padding(padding: EdgeInsets.symmetric(vertical: value), child: this);
  Widget padOnly({double top=0, double bottom=0, double left=0, double right=0}) =>
      Padding(
        padding: EdgeInsets.only(
            top: top, bottom: bottom, left: left, right: right),
        child: this,
      );
  Widget center() => Center(child: this);
  Widget expanded([int flex = 1]) => Expanded(flex: flex, child: this);
  Widget withRepaintBoundary() => RepaintBoundary(child: this);
  Widget opacity(double value) =>
      Opacity(opacity: value, child: this);
  Widget onTap(VoidCallback onTap) =>
      GestureDetector(onTap: onTap, child: this);
}