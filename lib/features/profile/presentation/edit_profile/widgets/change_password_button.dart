import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:easy_localization/easy_localization.dart';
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
      isLoading: isLoading,
      buttonText: 'profile.change_password'.tr(),
      onPressed: onPressed,
    );
  }
}
