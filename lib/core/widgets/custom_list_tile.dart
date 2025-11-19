import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomListTile extends StatelessWidget {
  final IconData? icon;
  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final double borderRadius;
  final EdgeInsetsGeometry? padding;
  final TextStyle? titleStyle;
  final TextStyle? subtitleStyle;
  final Color? iconColor;
  final Color? iconBackgroundColor;
  final bool showArrow;
  final bool showBorder;
  final Color? borderColor;

  final bool dense;

  const CustomListTile({
    super.key,
    this.icon,
    this.leading,
    required this.title,
    this.subtitle,
    this.trailing,
    this.onTap,
    this.backgroundColor,
    this.borderRadius = 12.0,
    this.padding,
    this.titleStyle,
    this.subtitleStyle,
    this.iconColor,
    this.iconBackgroundColor,
    this.showArrow = true,
    this.showBorder = false,
    this.borderColor,
    this.dense = false,
  });

  @override
  Widget build(BuildContext context) {
    // leading widget (icon or custom widget)
    Widget? leadingWidget;
    if (leading != null) {
      leadingWidget = leading;
    } else if (icon != null) {
      leadingWidget = Container(
        padding: EdgeInsets.all(10.r),
        decoration: BoxDecoration(
          color: iconBackgroundColor ?? context.secondaryContainer,
          borderRadius: BorderRadius.circular(10.r),
        ),
        child: Icon(
          icon,
          color: iconColor ?? AppColors.primaryColor,
          size: 22.sp,
        ),
      );
    }

    //  trailing widget
    Widget? trailingWidget;
    if (trailing != null) {
      trailingWidget = trailing;
    } else if (showArrow && onTap != null) {
      trailingWidget = Icon(
        Icons.arrow_forward_ios,
        color: context.colorScheme.secondaryFixed,
        size: 16.sp,
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border:
            showBorder
                ? Border.all(
                  color: borderColor ?? context.secondaryContainer,
                  width: 1,
                )
                : null,
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(borderRadius),
          child: Padding(
            padding:
                padding ??
                EdgeInsets.symmetric(
                  horizontal: 12.w,
                  vertical: dense ? 8.h : 12.h,
                ),
            child: Row(
              children: [
                if (leadingWidget != null) ...[
                  leadingWidget,
                  SizedBox(width: 12.w),
                ],

                // Title and subtitle
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        title,
                        style:
                            titleStyle ??
                            context.textTheme.titleMedium!.copyWith(
                              color: context.colorScheme.onPrimary,
                            ),
                      ),
                      if (subtitle != null) ...[
                        SizedBox(height: 4.h),
                        Text(
                          subtitle!,
                          style:
                              subtitleStyle ??
                              AppTextStyles.avenir14Regular.copyWith(
                                color: AppColors.grey400,
                              ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Trailing widget
                if (trailingWidget != null) ...[
                  SizedBox(width: 12.w),
                  trailingWidget,
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
