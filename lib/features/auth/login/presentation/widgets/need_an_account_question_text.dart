import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';

class NeedAnAccountQuestionText extends StatelessWidget {
  const NeedAnAccountQuestionText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text('auth.need_account'.tr(), style: context.textTheme.titleSmall),
        TextButton(
          onPressed: () {
            context.pushNamed(Routes.registerScreen);
          },
          style: TextButton.styleFrom(
            padding: EdgeInsets.zero,
            minimumSize: Size.zero,
            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          child: Text(
            'auth.sign_up'.tr(),
            style: context.textTheme.titleSmall?.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
