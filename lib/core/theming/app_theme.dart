import 'package:courier_app/core/theming/app_styles.dart';
import 'package:courier_app/core/constants/app_values.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

// Custom Theme Extension for Container Colors
class AppContainerColors extends ThemeExtension<AppContainerColors> {
  final Color onBoarding;
  final Color primary;
  final Color secondary;
  final Color card;
  final Color elevated;
  final Color outlined;
  final Color surfaceVariant;
  final Color highlight;
  final Color success;
  final Color error;
  final Color warning;
  final Color info;
  final Color notificationCard;

  const AppContainerColors({
    required this.onBoarding,
    required this.primary,
    required this.secondary,
    required this.card,
    required this.elevated,
    required this.outlined,
    required this.surfaceVariant,
    required this.highlight,
    required this.success,
    required this.error,
    required this.warning,
    required this.info,
    required this.notificationCard,
  });

  @override
  AppContainerColors copyWith({
    Color? onBoarding,
    Color? primary,
    Color? secondary,
    Color? card,
    Color? elevated,
    Color? outlined,
    Color? surfaceVariant,
    Color? highlight,
    Color? success,
    Color? error,
    Color? warning,
    Color? info,
    Color? notificationCard,
  }) {
    return AppContainerColors(
      onBoarding: onBoarding ?? this.onBoarding,
      primary: primary ?? this.primary,
      secondary: secondary ?? this.secondary,
      card: card ?? this.card,
      elevated: elevated ?? this.elevated,
      outlined: outlined ?? this.outlined,
      surfaceVariant: surfaceVariant ?? this.surfaceVariant,
      highlight: highlight ?? this.highlight,
      success: success ?? this.success,
      error: error ?? this.error,
      warning: warning ?? this.warning,
      info: info ?? this.info,
      notificationCard: notificationCard ?? this.notificationCard,
    );
  }

  @override
  AppContainerColors lerp(ThemeExtension<AppContainerColors>? other, double t) {
    if (other is! AppContainerColors) {
      return this;
    }
    return AppContainerColors(
      onBoarding: Color.lerp(onBoarding, other.onBoarding, t)!,
      primary: Color.lerp(primary, other.primary, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      card: Color.lerp(card, other.card, t)!,
      elevated: Color.lerp(elevated, other.elevated, t)!,
      outlined: Color.lerp(outlined, other.outlined, t)!,
      surfaceVariant: Color.lerp(surfaceVariant, other.surfaceVariant, t)!,
      highlight: Color.lerp(highlight, other.highlight, t)!,
      success: Color.lerp(success, other.success, t)!,
      error: Color.lerp(error, other.error, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      info: Color.lerp(info, other.info, t)!,
      notificationCard:
          Color.lerp(notificationCard, other.notificationCard, t)!,
    );
  }
}

class AppTheme {
  static const double _defaultRadius = 12.0;

  static ThemeData _buildTheme({
    required ColorScheme scheme,
    required Color scaffoldBg,
    required bool isDark,
  }) {
    final radius = BorderRadius.circular(_defaultRadius.r);

    return ThemeData(
      brightness: scheme.brightness,
      primaryColor: scheme.primary,
      scaffoldBackgroundColor: scaffoldBg,
      useMaterial3: true,
      colorScheme: scheme,
      fontFamily: Styles.fontFamily,

      // App Bar Theme
      appBarTheme: _appBarTheme(scheme, isDark),

      // Input Decoration Theme
      inputDecorationTheme: _inputDecorationTheme(
        fillColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        borderColor: scheme.primary,
        isDark: isDark,
      ),
      // Dropdown Menu Theme
      dropdownMenuTheme: DropdownMenuThemeData(
        inputDecorationTheme: InputDecorationTheme(
          filled: false,
          fillColor: Colors.transparent,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
            borderSide: BorderSide(
              color: isDark ? AppColors.grey300 : AppColors.grey500,
              width: 1,
            ),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
            borderSide: BorderSide(
              color: isDark ? AppColors.grey300 : AppColors.grey500,
              width: 1,
            ),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
            borderSide: BorderSide(color: AppColors.primaryColor),
          ),
          hintStyle:
              isDark
                  ? AppTextStyles.avenir14Regular.copyWith(
                    color: AppColors.grey300,
                  )
                  : AppTextStyles.avenir14Regular.copyWith(
                    color: AppColors.grey500,
                  ),
        ),
      ),

      // Elevated Button Theme
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p16.w,
            vertical: AppPadding.p14.h,
          ),
          backgroundColor: scheme.secondary,
          foregroundColor: scheme.onSecondary,
          shape: RoundedRectangleBorder(borderRadius: radius),
          elevation: 0,
          shadowColor: Colors.transparent,
          textStyle: AppTextStyles.buttonTextStyle.copyWith(
            color: scheme.onSecondary,
          ),
        ),
      ),

      // Filled Button Theme
      filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p16.w,
            vertical: AppPadding.p14.h,
          ),
          backgroundColor: scheme.primary,
          foregroundColor:
              isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: AppTextStyles.buttonTextStyle.copyWith(
            color: isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
          ),
        ),
      ),

      // Outlined Button Theme
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p16.w,
            vertical: AppPadding.p14.h,
          ),
          backgroundColor: Colors.transparent,
          foregroundColor: scheme.onSurface,
          shape: RoundedRectangleBorder(borderRadius: radius),
          side: BorderSide(
            color: isDark ? AppColors.grey600 : AppColors.grey300,
            width: 1.5,
          ),
          textStyle: AppTextStyles.avenir14Medium.copyWith(
            color: scheme.onSurface,
          ),
        ),
      ),

      // Text Button Theme
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          padding: EdgeInsets.symmetric(
            horizontal: AppPadding.p16.w,
            vertical: AppPadding.p14.h,
          ),
          foregroundColor: scheme.primary,
          backgroundColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: radius),
          textStyle: AppTextStyles.avenir14Medium.copyWith(
            color: scheme.primary,
          ),
        ),
      ),

      // Icon Button Theme
      iconButtonTheme: IconButtonThemeData(
        style: IconButton.styleFrom(
          foregroundColor: scheme.onSurface,
          iconSize: 24,
        ),
      ),

      // Card Theme
      cardTheme: CardThemeData(
        color: scheme.surface,
        elevation: isDark ? 2 : 1,
        shadowColor: isDark ? Colors.black54 : Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: radius),
        margin: EdgeInsets.zero,
      ),

      // Dialog Theme
      dialogTheme: DialogThemeData(
        backgroundColor: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: radius),
        titleTextStyle: AppTextStyles.avenir18Black.copyWith(
          color: scheme.onSurface,
        ),
        contentTextStyle: AppTextStyles.avenir14Regular.copyWith(
          color: scheme.onSurface,
        ),
      ),

      // Bottom Sheet Theme
      bottomSheetTheme: BottomSheetThemeData(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        modalBackgroundColor: scheme.surface,
        elevation: 8,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
        ),
      ),

      // List Tile Theme
      listTileTheme: ListTileThemeData(
        tileColor: scheme.surface,
        selectedTileColor: scheme.primary.withValues(alpha: 0.1),
        iconColor: scheme.onSurface,
        textColor: scheme.onSurface,
        shape: RoundedRectangleBorder(borderRadius: radius),
        horizontalTitleGap: AppPadding.p12.w,
        contentPadding: EdgeInsets.symmetric(
          horizontal: AppPadding.p16.w,
          vertical: AppPadding.p8.h,
        ),
      ),

      // Divider Theme
      dividerTheme: DividerThemeData(
        color: isDark ? AppColors.grey700 : AppColors.grey200,
        thickness: 1,
        space: 1,
      ),

      // Chip Theme
      chipTheme: ChipThemeData(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.grey100,
        selectedColor: scheme.primary.withValues(alpha: 0.2),
        disabledColor: isDark ? AppColors.grey800 : AppColors.grey200,
        deleteIconColor: scheme.onSurface,
        labelStyle: AppTextStyles.avenir12Medium.copyWith(
          color: scheme.onSurface,
        ),
        shape: RoundedRectangleBorder(borderRadius: radius),
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p12.w,
          vertical: AppPadding.p8.h,
        ),
      ),

      // Checkbox Theme
      checkboxTheme: CheckboxThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return scheme.primary;
          }
          return Colors.transparent;
        }),
        checkColor: WidgetStateProperty.all(
          isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
        ),
        side: BorderSide(
          color: isDark ? AppColors.grey500 : AppColors.grey400,
          width: 2,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4.r)),
      ),

      // Radio Theme
      radioTheme: RadioThemeData(
        fillColor: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return scheme.primary;
          }
          return isDark ? AppColors.grey500 : AppColors.grey400;
        }),
      ),

      // Slider Theme
      sliderTheme: SliderThemeData(
        activeTrackColor: scheme.primary,
        inactiveTrackColor: isDark ? AppColors.grey700 : AppColors.grey300,
        thumbColor: scheme.primary,
        overlayColor: scheme.primary.withValues(alpha: 0.2),
        valueIndicatorColor: scheme.primary,
        valueIndicatorTextStyle: AppTextStyles.avenir12Medium.copyWith(
          color: isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
        ),
      ),

      // Progress Indicator Theme
      progressIndicatorTheme: ProgressIndicatorThemeData(
        color: scheme.primary,
        linearTrackColor: isDark ? AppColors.grey700 : AppColors.grey200,
        circularTrackColor: isDark ? AppColors.grey700 : AppColors.grey200,
      ),

      // Tab Bar Theme
      tabBarTheme: TabBarThemeData(
        labelColor: scheme.primary,
        unselectedLabelColor: isDark ? AppColors.grey400 : AppColors.grey600,
        indicator: UnderlineTabIndicator(
          borderSide: BorderSide(color: scheme.primary, width: 2),
        ),
        labelStyle: AppTextStyles.avenir14Bold,
        unselectedLabelStyle: AppTextStyles.avenir14Medium,
      ),

      // Snackbar Theme
      snackBarTheme: SnackBarThemeData(
        backgroundColor: isDark ? AppColors.grey800 : AppColors.grey700,
        contentTextStyle: AppTextStyles.avenir14Regular.copyWith(
          color: AppColors.white,
        ),
        shape: RoundedRectangleBorder(borderRadius: radius),
        behavior: SnackBarBehavior.floating,
      ),

      // Expansion Tile Theme
      expansionTileTheme: ExpansionTileThemeData(
        backgroundColor: scheme.surface,
        collapsedBackgroundColor: scheme.surface,
        collapsedIconColor: isDark ? AppColors.grey400 : AppColors.grey600,
        iconColor: scheme.primary,
        textColor: scheme.onSurface,
        collapsedTextColor: scheme.onSurface,
        shape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: isDark ? AppColors.grey700 : AppColors.grey300,
            width: 1,
          ),
        ),
        collapsedShape: RoundedRectangleBorder(
          borderRadius: radius,
          side: BorderSide(
            color: isDark ? AppColors.grey800 : AppColors.grey200,
            width: 1,
          ),
        ),
        tilePadding: EdgeInsets.symmetric(
          horizontal: AppPadding.p16.w,
          vertical: AppPadding.p8.h,
        ),
        childrenPadding: EdgeInsets.symmetric(
          horizontal: AppPadding.p16.w,
          vertical: AppPadding.p12.h,
        ),
        expandedAlignment: Alignment.centerLeft,
      ),

      // Text Theme
      textTheme: TextTheme(
        displayLarge: AppTextStyles.avenir30Black.copyWith(
          color: scheme.primaryFixed,
        ),
        displayMedium: AppTextStyles.avenir25Black.copyWith(
          color: scheme.onSurface,
        ),
        displaySmall: AppTextStyles.avenir20Bold.copyWith(
          color: scheme.onSurface,
        ),
        headlineLarge: AppTextStyles.avenir24Bold.copyWith(
          color: scheme.onSurface,
        ),
        headlineMedium: AppTextStyles.avenir20Bold.copyWith(
          color: scheme.onPrimary,
        ),
        headlineSmall: AppTextStyles.avenir18Black.copyWith(
          color: scheme.onSurface,
        ),
        titleLarge: AppTextStyles.avenir18Medium.copyWith(
          color: scheme.onSurface,
        ),
        titleMedium: AppTextStyles.avenir16Medium.copyWith(
          color: scheme.onSurface,
        ),
        titleSmall: AppTextStyles.avenir14Bold.copyWith(
          color: scheme.secondaryFixed,
        ),
        bodyLarge: AppTextStyles.appBarTextStyle.copyWith(
          color: scheme.onPrimary,
        ),
        bodyMedium: AppTextStyles.avenir14Regular.copyWith(
          color: scheme.secondaryFixed,
        ),
        bodySmall: AppTextStyles.avenir12Regular.copyWith(
          color: scheme.onSurface.withValues(alpha: 0.7),
        ),
        labelLarge: AppTextStyles.avenir14Bold.copyWith(
          color: scheme.onSurface,
        ),
        labelMedium: AppTextStyles.avenir12Medium.copyWith(
          color: scheme.onSurface.withValues(alpha: 0.87),
        ),
        labelSmall: AppTextStyles.selectedNavBar.copyWith(
          color: scheme.secondary,
        ),
      ),

      // Navigation Bar Theme
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor:
            isDark ? AppColors.darkScaffoldBackgroundColor : AppColors.white,
        indicatorColor: scheme.primary.withValues(alpha: 0.2),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return AppTextStyles.selectedNavBar;
          }
          return AppTextStyles.nonSelectedNavBar.copyWith(
            color: isDark ? AppColors.grey400 : AppColors.grey600,
          );
        }),
        iconTheme: WidgetStateProperty.resolveWith((states) {
          if (states.contains(WidgetState.selected)) {
            return const IconThemeData(color: AppColors.primaryColor);
          }
          return IconThemeData(
            color: isDark ? AppColors.grey400 : AppColors.grey600,
          );
        }),
        elevation: 0,
        height: 70.h,
      ),

      // Bottom Navigation Bar Theme
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor:
            isDark ? AppColors.darkScaffoldBackgroundColor : AppColors.white,
        selectedItemColor: AppColors.primaryColor,
        unselectedItemColor: isDark ? AppColors.grey400 : AppColors.grey600,
        selectedLabelStyle: AppTextStyles.selectedNavBar,
        unselectedLabelStyle: AppTextStyles.nonSelectedNavBar.copyWith(
          color: isDark ? AppColors.grey400 : AppColors.grey600,
        ),
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),

      // Floating Action Button Theme
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: scheme.primary,
        foregroundColor:
            isDark ? AppColors.darkOnPrimary : AppColors.lightOnPrimary,
        elevation: 6,
        shape: RoundedRectangleBorder(borderRadius: radius),
      ),

      // Tooltip Theme
      tooltipTheme: TooltipThemeData(
        decoration: BoxDecoration(
          color: isDark ? AppColors.grey800 : AppColors.grey700,
          borderRadius: radius,
        ),
        textStyle: AppTextStyles.avenir12Regular.copyWith(
          color: AppColors.white,
        ),
        padding: EdgeInsets.symmetric(
          horizontal: AppPadding.p12.w,
          vertical: AppPadding.p8.h,
        ),
      ),

      // Popup Menu Theme
      popupMenuTheme: PopupMenuThemeData(
        color: scheme.surface,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: radius),
        textStyle: AppTextStyles.avenir14Regular.copyWith(
          color: scheme.onSurface,
        ),
      ),

      // Badge Theme
      badgeTheme: BadgeThemeData(
        backgroundColor: AppColors.red,
        textColor: AppColors.white,
        textStyle: AppTextStyles.avenir10Regular.copyWith(
          color: AppColors.white,
          fontWeight: FontWeight.bold,
        ),
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 2.h),
      ),

      // Extensions for custom properties
      extensions: <ThemeExtension<dynamic>>[
        AppContainerColors(
          onBoarding:
              isDark ? AppColors.white : AppColors.darkScaffoldBackgroundColor,

          primary:
              isDark
                  ? AppColors.white.withValues(alpha: 0.1)
                  : AppColors.lightBlueGray,
          secondary:
              isDark
                  ? AppColors.white.withValues(alpha: 0.1)
                  : AppColors.lightBlueGray.withValues(alpha: 0.3),
          card:
              isDark
                  ? AppColors.darkSurface.withValues(alpha: 0.6)
                  : AppColors.offWhite,
          elevated: isDark ? AppColors.grey700 : AppColors.white,
          outlined: Colors.transparent,
          surfaceVariant: isDark ? AppColors.grey800 : AppColors.grey100,
          highlight: scheme.primary.withValues(alpha: 0.1),
          success: AppColors.successColor.withValues(alpha: isDark ? 0.2 : 0.1),
          error: AppColors.errorColor.withValues(alpha: isDark ? 0.2 : 0.1),
          warning: AppColors.salmon.withValues(alpha: isDark ? 0.2 : 0.1),
          info: AppColors.steelBlue.withValues(alpha: isDark ? 0.2 : 0.1),
          notificationCard:
              isDark
                  ? AppColors.grey800.withValues(alpha: 0.3)
                  : AppColors.grey300.withValues(alpha: 0.5),
        ),
      ],
    );
  }

  // Light Theme
  static ThemeData get lightTheme => _buildTheme(
    scheme: _lightColorScheme,
    scaffoldBg: AppColors.lightScaffoldBackgroundColor,
    isDark: false,
  );

  // Dark Theme
  static ThemeData get darkTheme => _buildTheme(
    scheme: _darkColorScheme,
    scaffoldBg: AppColors.darkScaffoldBackgroundColor,
    isDark: true,
  );

  // Light Color Scheme
  static const ColorScheme _lightColorScheme = ColorScheme.light(
    primary: AppColors.white,
    onPrimary: AppColors.black,
    secondary: AppColors.secondaryColor,
    onSecondary: AppColors.primaryColor,
    onSecondaryFixed: AppColors.grey200,
    onPrimaryFixed: AppColors.secondaryColor,
    tertiary: AppColors.tertiaryColor,
    onTertiary: AppColors.secondaryColor,
    surfaceContainer: AppColors.lightScaffoldBackgroundColor,
    primaryContainer: AppColors.lightPrimaryContainer,
    onPrimaryContainer: AppColors.lightOnPrimaryContainer,
    inversePrimary: AppColors.grey100,
    surface: AppColors.darkSurface,
    onSurface: AppColors.lightOnSurface,
    inverseSurface: AppColors.white,
    error: AppColors.errorColor,
    onError: AppColors.white,
    outline: AppColors.grey300,
    outlineVariant: AppColors.grey100,
    shadow: AppColors.grey200,
    primaryFixed: AppColors.white,
    secondaryFixed: AppColors.grey500,
    surfaceContainerHighest: AppColors.grey100,
  );

  // Dark Color Scheme
  static const ColorScheme _darkColorScheme = ColorScheme.dark(
    primary: AppColors.white,
    onPrimary: AppColors.white,
    secondary: AppColors.primaryColor,
    onSecondary: AppColors.white,
    onSecondaryFixed: AppColors.primaryColor,
    onPrimaryFixed: AppColors.primaryColor,
    tertiary: AppColors.tertiaryColor,
    onTertiary: AppColors.primaryColor,
    surfaceContainer: AppColors.darkScaffoldBackgroundColor,
    primaryContainer: AppColors.darkPrimaryContainer,
    onPrimaryContainer: AppColors.darkOnPrimaryContainer,
    inversePrimary: AppColors.grey800,
    inverseSurface: AppColors.primaryColor,
    surface: AppColors.darkSurface,
    onSurface: AppColors.darkOnSurface,
    error: AppColors.errorColor,
    onError: AppColors.white,
    outline: AppColors.grey400,
    shadow: AppColors.grey600,
    primaryFixed: AppColors.black,
    secondaryFixed: AppColors.grey300,
    surfaceContainerHighest: AppColors.grey800,
  );

  // App Bar Theme
  static AppBarTheme _appBarTheme(ColorScheme colorScheme, bool isDark) {
    return AppBarTheme(
      toolbarHeight: 56,
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
        statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
        statusBarColor: Colors.transparent,
        systemNavigationBarColor:
            isDark
                ? AppColors.darkScaffoldBackgroundColor
                : AppColors.lightScaffoldBackgroundColor,
        systemNavigationBarIconBrightness:
            isDark ? Brightness.light : Brightness.dark,
      ),
      surfaceTintColor: Colors.transparent,
      backgroundColor:
          isDark ? AppColors.darkScaffoldBackgroundColor : AppColors.white,
      elevation: 0,
      shadowColor: isDark ? AppColors.black : AppColors.white,
      scrolledUnderElevation: 8,
      centerTitle: true,
    );
  }

  // Input Decoration Theme
  static InputDecorationTheme _inputDecorationTheme({
    required Color fillColor,
    required Color borderColor,
    required bool isDark,
  }) {
    return InputDecorationTheme(
      errorStyle: const TextStyle(color: Colors.red),
      filled: true,
      fillColor: Colors.transparent,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.r),
        borderSide: BorderSide(color: AppColors.grey50),
      ),

      contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
      prefixIconConstraints: const BoxConstraints(minWidth: 40, maxWidth: 40),
      prefixIconColor: AppColors.grey200,
      suffixIconConstraints: const BoxConstraints(
        minWidth: 44,
        maxWidth: 44,
        minHeight: 44,
        maxHeight: 44,
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.r),
        borderSide: const BorderSide(
          style: BorderStyle.solid,
          width: 1,
          color: Colors.red,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.r),
        borderSide: BorderSide(
          style: BorderStyle.solid,
          width: 1,
          color: isDark ? AppColors.grey300 : AppColors.grey500,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.r),
        borderSide: BorderSide(
          style: BorderStyle.solid,
          width: 1,
          color: AppColors.primaryColor,
        ),
      ),

      hintStyle:
          isDark
              ? AppTextStyles.avenir14Regular.copyWith(color: AppColors.grey300)
              : AppTextStyles.avenir14Regular.copyWith(
                color: AppColors.grey500,
              ),
    );
  }
}
