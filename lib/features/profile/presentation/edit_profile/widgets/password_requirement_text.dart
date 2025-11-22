import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class PasswordRequirementText extends StatelessWidget {
  const PasswordRequirementText({super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      'profile.password_requirement_text'.tr(),
      style: context.textTheme.bodyMedium,
    );
  }
}
