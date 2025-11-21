import 'package:flutter/material.dart';

import '../../../theming/app_theme.dart';

extension ThemeExtensions on BuildContext {
  bool get isRtl => Directionality.of(this) == TextDirection.rtl;
  ColorScheme get colorScheme => Theme.of(this).colorScheme;

  TextTheme get textTheme => Theme.of(this).textTheme;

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
  Color get notificationCard => containerColors.notificationCard;
}
