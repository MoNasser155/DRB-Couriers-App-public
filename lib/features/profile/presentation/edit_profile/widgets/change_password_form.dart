import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/widgets/custom_pass_filed.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ChangePasswordForm extends StatelessWidget {
  const ChangePasswordForm({
    super.key,
    required this.oldPasswordController,
    required this.newPasswordController,
    required this.confirmPasswordController,
  });

  final TextEditingController oldPasswordController;
  final TextEditingController newPasswordController;
  final TextEditingController confirmPasswordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PassFieldWithLabel(
          hint: 'profile.old_password'.tr(),
          controller: oldPasswordController,
          validate: (value) {
            return Validators.validateLoginPassword(value);
          },
        ),
        verticalSpace(16),
        PassFieldWithLabel(
          hint: 'profile.new_password'.tr(),
          controller: newPasswordController,
          validate: (value) {
            return Validators.validatePassword(value);
          },
        ),
        verticalSpace(16),
        PassFieldWithLabel(
          hint: 'profile.confirm_new_password'.tr(),
          controller: confirmPasswordController,
          validate: (value) {
            return Validators.validateConfirmPassword(
              value,
              newPasswordController.text,
            );
          },
        ),
      ],
    );
  }
}
