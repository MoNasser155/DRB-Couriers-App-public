import 'package:flutter/material.dart';

extension OtherContextExtensions on BuildContext {
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;
}
