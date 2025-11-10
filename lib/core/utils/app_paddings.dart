import 'package:flutter/material.dart';

class AppPadding {
  AppPadding._();

  // Padding values
  static const double small = 8.0;
  static const double medium = 16.0;
  static const double large = 24.0;
  static const double extraLarge = 32.0;

  // Screen padding  default
  static const EdgeInsets screenPadding = EdgeInsets.symmetric(
    horizontal: 24.0,
    vertical: 32.0,
  );

  // Horizontal paddings
  static const EdgeInsets horizontalSmall = EdgeInsets.symmetric(
    horizontal: small,
  );
  static const EdgeInsets horizontalMedium = EdgeInsets.symmetric(
    horizontal: medium,
  );
  static const EdgeInsets horizontalLarge = EdgeInsets.symmetric(
    horizontal: large,
  );
  static const EdgeInsets horizontalExtraLarge = EdgeInsets.symmetric(
    horizontal: extraLarge,
  );

  // Vertical paddings
  static const EdgeInsets verticalSmall = EdgeInsets.symmetric(vertical: small);
  static const EdgeInsets verticalMedium = EdgeInsets.symmetric(
    vertical: medium,
  );
  static const EdgeInsets verticalLarge = EdgeInsets.symmetric(vertical: large);
  static const EdgeInsets verticalExtraLarge = EdgeInsets.symmetric(
    vertical: extraLarge,
  );

  // All sides equal
  static const EdgeInsets allSmall = EdgeInsets.all(small);
  static const EdgeInsets allMedium = EdgeInsets.all(medium);
  static const EdgeInsets allLarge = EdgeInsets.all(large);
  static const EdgeInsets allExtraLarge = EdgeInsets.all(extraLarge);

  // Specific sides
  static const EdgeInsets onlyTop = EdgeInsets.only(top: medium);
  static const EdgeInsets onlyBottom = EdgeInsets.only(bottom: medium);
  static const EdgeInsets onlyLeft = EdgeInsets.only(left: medium);
  static const EdgeInsets onlyRight = EdgeInsets.only(right: medium);

  // Common combinations
  static const EdgeInsets card = EdgeInsets.all(16.0);
  static const EdgeInsets listItem = EdgeInsets.symmetric(
    horizontal: 16.0,
    vertical: 12.0,
  );
  static const EdgeInsets button = EdgeInsets.symmetric(
    horizontal: 24.0,
    vertical: 12.0,
  );
}
