import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';

class PasswordRequirementText extends StatelessWidget {
  const PasswordRequirementText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'Your new password must be different from previous used passwords.',
      style: context.textTheme.bodyMedium!.copyWith(
        color: context.colorScheme.secondaryFixed,
      ),
    );
  }
}
