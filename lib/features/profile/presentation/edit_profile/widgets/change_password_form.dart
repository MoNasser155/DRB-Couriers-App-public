import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/helpers/helper_methods/validators.dart';
import 'package:courier_app/core/widgets/custom_pass_filed.dart';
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
          hint: 'Old password',
          controller: oldPasswordController,
          enabeledBorder: Colors.white.withValues(alpha: 0.6),
          iconColor: Colors.white.withValues(alpha: 0.6),
          validate: (value) {
            return Validators.validateLoginPassword(value);
          },
        ),
        verticalSpace(16),
        PassFieldWithLabel(
          hint: 'New password',
          controller: newPasswordController,
          enabeledBorder: Colors.white.withValues(alpha: 0.6),
          iconColor: Colors.white.withValues(alpha: 0.6),
          validate: (value) {
            return Validators.validatePassword(value);
          },
        ),
        verticalSpace(16),
        PassFieldWithLabel(
          hint: 'Confirm new password',
          controller: confirmPasswordController,
          enabeledBorder: Colors.white.withValues(alpha: 0.6),
          iconColor: Colors.white.withValues(alpha: 0.6),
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
