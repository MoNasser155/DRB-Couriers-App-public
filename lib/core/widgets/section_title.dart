import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class SectionTitle extends StatelessWidget {
  final String title;
  final Color? color;
  final TextStyle? textStyle;

  const SectionTitle({
    super.key,
    required this.title,
    this.color,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style:
            textStyle ??
            AppTextStyles.avenir20Bold.copyWith(
              color: color ?? AppColors.primaryColor,
            ),
      ),
    );
  }
}
