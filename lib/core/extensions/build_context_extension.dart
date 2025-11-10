import 'package:flutter/material.dart';

extension BuildContextExtensions on BuildContext {
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
