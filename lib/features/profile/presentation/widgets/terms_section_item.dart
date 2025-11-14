import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class TermsSectionItem extends StatelessWidget {
  const TermsSectionItem({
    super.key,
    required this.number,
    required this.title,
    required this.content,
  });

  final int number;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$number. $title',
          style: AppTextStyles.avenir16Medium.copyWith(
            color: AppColors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        verticalSpace(8),
        Text(
          content,
          style: AppTextStyles.avenir14Regular.copyWith(
            color: AppColors.offWhite,
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
