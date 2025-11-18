import 'package:flutter/material.dart';

extension ThemeExtensions on BuildContext {
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;
}
