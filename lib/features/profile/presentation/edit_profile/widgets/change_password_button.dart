import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class ChangePasswordButton extends StatelessWidget {
  const ChangePasswordButton({
    super.key,
    required this.onPressed,
    this.isLoading = false,
  });

  final VoidCallback onPressed;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: isLoading ? 'Changing...' : 'Change password',
      textStyle: AppTextStyles.avenir15Bold.copyWith(color: AppColors.white),
      onPressed: onPressed,
    );
  }
}
