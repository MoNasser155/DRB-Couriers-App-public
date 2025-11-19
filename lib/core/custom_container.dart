import 'package:flutter/material.dart';
import 'theming/test_theme.dart';

/// Extension on BuildContext to easily access container colors
extension ThemeExtensions on BuildContext {
  /// Access container colors from theme
  AppContainerColors get containerColors =>
      Theme.of(this).extension<AppContainerColors>()!;

  /// Quick access to common container colors
  Color get onBoardingContainer => containerColors.onBoarding;
  Color get primaryContainer => containerColors.primary;
  Color get secondaryContainer => containerColors.secondary;
  Color get cardContainer => containerColors.card;
  Color get elevatedContainer => containerColors.elevated;
  Color get outlinedContainer => containerColors.outlined;
  Color get surfaceVariantContainer => containerColors.surfaceVariant;
  Color get highlightContainer => containerColors.highlight;
  Color get successContainer => containerColors.success;
  Color get errorContainer => containerColors.error;
  Color get warningContainer => containerColors.warning;
  Color get infoContainer => containerColors.info;
}
