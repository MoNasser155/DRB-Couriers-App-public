import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class ResetPasswordDescription extends StatelessWidget {
  const ResetPasswordDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Enter your Email and we\'ll send you a reset password link',
      style: AppTextStyles.avenir14Regular.copyWith(
        color: AppColors.offWhite,
      ),
    );
  }
}

