import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class PasswordRequirementText extends StatelessWidget {
  const PasswordRequirementText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Your new password must be different from previous used passwords.',
      style: AppTextStyles.avenir14Medium.copyWith(color: AppColors.offWhite),
    );
  }
}
