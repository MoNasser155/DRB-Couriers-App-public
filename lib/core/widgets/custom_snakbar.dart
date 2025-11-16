import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

import '../theming/app_text_styles.dart';

void showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: AppTextStyles.buttonTextStyle),
      backgroundColor: AppColors.errorColor,
    ),
  );
}

void showSuccessSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message, style: AppTextStyles.buttonTextStyle),
      backgroundColor: AppColors.successColor,
    ),
  );
}
