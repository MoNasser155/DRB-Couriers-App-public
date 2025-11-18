import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';

class ResetPasswordDescription extends StatelessWidget {
  const ResetPasswordDescription({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Enter your Email and we\'ll send you a reset password link',
      style: context.textTheme.bodyMedium,
    );
  }
}
