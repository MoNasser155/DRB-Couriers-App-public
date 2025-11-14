import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:flutter/material.dart';
import '../../../../../core/theming/app_text_styles.dart';
import 'sections/sign_up_info_section.dart';

class SignUpBody extends StatelessWidget {
  const SignUpBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        verticalSpace(AppPadding.pf16),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
          child: Column(
            spacing: AppSpacing.v6,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sign Up', style: AppTextStyles.avenir25Heavy),
              Text(
                'Please input your information',
                style: AppTextStyles.avenir13Regular,
              ),
              verticalSpace(AppSpacing.v12),
            ],
          ),
        ),
        SignUpInfoSection(),
      ],
    );
  }
}
