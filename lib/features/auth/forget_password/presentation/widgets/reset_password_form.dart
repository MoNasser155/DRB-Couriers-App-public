import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class ResetPasswordForm extends StatelessWidget {
  const ResetPasswordForm({
    super.key,
    required this.emailController,
  });

  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      controller: emailController,
      hint: 'Enter your email address',
      inputType: TextInputType.emailAddress,
      enabeledBorder: Colors.white.withValues(alpha: 0.6),
    );
  }
}

