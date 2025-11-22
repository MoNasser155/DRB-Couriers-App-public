import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'sections/sign_up_info_section.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          verticalSpace(AppPadding.pf16),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
            child: Column(
              spacing: AppSpacing.v6,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'auth.sign_up'.tr(),
                  style: context.textTheme.displayMedium,
                ),
                Text(
                  'auth.please_input_info'.tr(),
                  style: context.textTheme.titleSmall!.copyWith(
                    fontSize: 12.sp,
                  ),
                ),
                verticalSpace(AppSpacing.v12),
              ],
            ),
          ),
          SignUpInfoSection(),
        ],
      ),
    );
  }
}
