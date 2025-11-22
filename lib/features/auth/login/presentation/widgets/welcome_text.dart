import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class WelcomeText extends StatelessWidget {
  const WelcomeText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('auth.welcome_back'.tr(), style: context.textTheme.displayMedium),
        verticalSpace(7),
        Text(
          'auth.please_input_info'.tr(),
          style: context.textTheme.titleSmall,
        ),
      ],
    );
  }
}
