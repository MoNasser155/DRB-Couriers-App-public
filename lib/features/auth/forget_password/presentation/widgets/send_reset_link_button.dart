import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';

class SendResetLinkButton extends StatelessWidget {
  const SendResetLinkButton({
    super.key,
    required this.onPressed,
  });

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return AppTextButton(
      buttonText: 'Send',
      textStyle: AppTextStyles.avenir15Bold.copyWith(
        color: AppColors.white,
      ),
      onPressed: onPressed,
    );
  }
}

