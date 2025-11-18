import 'package:flutter/material.dart';
import 'theming/test_theme.dart';

/// Extension on BuildContext to easily access container colors
extension ThemeExtensions on BuildContext {
  /// Access container colors from theme
  AppContainerColors get containerColors =>
      Theme.of(this).extension<AppContainerColors>()!;

  /// Quick access to common container colors
  Color get primaryContainer => containerColors.primary;
  Color get secondaryContainer => containerColors.secondary;
  Color get tertiaryContainer => containerColors.tertiary;
  Color get cardContainer => containerColors.card;
  Color get elevatedContainer => containerColors.elevated;
  Color get outlinedContainer => containerColors.outlined;
  Color get surfaceVariantContainer => containerColors.surfaceVariant;
  Color get highlightContainer => containerColors.highlight;
  Color get successContainer => containerColors.success;
  Color get errorContainer => containerColors.error;
  Color get warningContainer => containerColors.warning;
  Color get infoContainer => containerColors.info;

  /// Check if current theme is dark
  bool get isDarkMode => Theme.of(this).brightness == Brightness.dark;

  /// Get theme-aware color (returns different colors based on theme)
  Color getThemeColor({required Color light, required Color dark}) {
    return isDarkMode ? dark : light;
  }
}

/// Pre-built container decoration helpers
class ContainerDecorations {
  /// Primary container with rounded corners
  static BoxDecoration primary(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.primaryContainer,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  /// Secondary container with rounded corners
  static BoxDecoration secondary(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.secondaryContainer,
      borderRadius: BorderRadius.circular(radius),
    );
  }

  /// Card style container
  static BoxDecoration card(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.cardContainer,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: context.isDarkMode ? Colors.black26 : Colors.black12,
          blurRadius: 8,
          offset: const Offset(0, 2),
        ),
      ],
    );
  }

  /// Elevated container with shadow
  static BoxDecoration elevated(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.elevatedContainer,
      borderRadius: BorderRadius.circular(radius),
      boxShadow: [
        BoxShadow(
          color: context.isDarkMode ? Colors.black38 : Colors.black12,
          blurRadius: 12,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }

  /// Outlined container
  static BoxDecoration outlined(
    BuildContext context, {
    double radius = 12,
    double borderWidth = 1.5,
    Color? borderColor,
  }) {
    return BoxDecoration(
      color: context.outlinedContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color:
            borderColor ??
            (context.isDarkMode ? Colors.grey.shade700 : Colors.grey.shade300),
        width: borderWidth,
      ),
    );
  }

  /// Success container (green tint)
  static BoxDecoration success(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.successContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        width: 1,
      ),
    );
  }

  /// Error container (red tint)
  static BoxDecoration error(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.errorContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Theme.of(context).colorScheme.error.withOpacity(0.3),
        width: 1,
      ),
    );
  }

  /// Warning container (orange/salmon tint)
  static BoxDecoration warning(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.warningContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        width: 1,
      ),
    );
  }

  /// Info container (blue tint)
  static BoxDecoration info(BuildContext context, {double radius = 12}) {
    return BoxDecoration(
      color: context.infoContainer,
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        width: 1,
      ),
    );
  }

  /// Gradient container
  static BoxDecoration gradient(
    BuildContext context, {
    required List<Color> colors,
    double radius = 12,
    AlignmentGeometry begin = Alignment.topLeft,
    AlignmentGeometry end = Alignment.bottomRight,
  }) {
    return BoxDecoration(
      gradient: LinearGradient(colors: colors, begin: begin, end: end),
      borderRadius: BorderRadius.circular(radius),
    );
  }

  /// Glassmorphism effect container
  static BoxDecoration glass(
    BuildContext context, {
    double radius = 12,
    double opacity = 0.1,
  }) {
    return BoxDecoration(
      color: Theme.of(context).colorScheme.surface.withOpacity(opacity),
      borderRadius: BorderRadius.circular(radius),
      border: Border.all(
        color: Theme.of(context).colorScheme.onSurface.withOpacity(0.1),
        width: 1,
      ),
      boxShadow: [
        BoxShadow(
          color: context.isDarkMode ? Colors.black38 : Colors.black12,
          blurRadius: 10,
          offset: const Offset(0, 4),
        ),
      ],
    );
  }
}

/// Custom Container widget with theme-aware colors
class ThemedContainer extends StatelessWidget {
  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? width;
  final double? height;
  final Alignment? alignment;
  final BoxDecoration Function(BuildContext)? decoration;
  final ContainerType type;
  final double borderRadius;
  final Color? customColor;
  final VoidCallback? onTap;

  const ThemedContainer({
    super.key,
    this.child,
    this.padding,
    this.margin,
    this.width,
    this.height,
    this.alignment,
    this.decoration,
    this.type = ContainerType.primary,
    this.borderRadius = 12,
    this.customColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    BoxDecoration finalDecoration;

    if (decoration != null) {
      finalDecoration = decoration!(context);
    } else if (customColor != null) {
      finalDecoration = BoxDecoration(
        color: customColor,
        borderRadius: BorderRadius.circular(borderRadius),
      );
    } else {
      finalDecoration = _getDecorationByType(context);
    }

    final container = Container(
      width: width,
      height: height,
      padding: padding,
      margin: margin,
      alignment: alignment,
      decoration: finalDecoration,
      child: child,
    );

    if (onTap != null) {
      return InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(borderRadius),
        child: container,
      );
    }

    return container;
  }

  BoxDecoration _getDecorationByType(BuildContext context) {
    switch (type) {
      case ContainerType.primary:
        return ContainerDecorations.primary(context, radius: borderRadius);
      case ContainerType.secondary:
        return ContainerDecorations.secondary(context, radius: borderRadius);
      case ContainerType.card:
        return ContainerDecorations.card(context, radius: borderRadius);
      case ContainerType.elevated:
        return ContainerDecorations.elevated(context, radius: borderRadius);
      case ContainerType.outlined:
        return ContainerDecorations.outlined(context, radius: borderRadius);
      case ContainerType.success:
        return ContainerDecorations.success(context, radius: borderRadius);
      case ContainerType.error:
        return ContainerDecorations.error(context, radius: borderRadius);
      case ContainerType.warning:
        return ContainerDecorations.warning(context, radius: borderRadius);
      case ContainerType.info:
        return ContainerDecorations.info(context, radius: borderRadius);
    }
  }
}

enum ContainerType {
  primary,
  secondary,
  card,
  elevated,
  outlined,
  success,
  error,
  warning,
  info,
}
