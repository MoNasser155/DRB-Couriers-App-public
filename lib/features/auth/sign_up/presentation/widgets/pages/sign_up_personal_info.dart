import 'package:courier_app/core/constants/app_values.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/theming/app_text_styles.dart';
import '../../../../../../core/widgets/custom_pass_filed.dart';
import '../../../../../../core/widgets/custom_text_field.dart';

class SignUpPersonalInfo extends StatelessWidget {
  const SignUpPersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: Column(
        spacing: AppSpacing.v8,
        children: [
          Center(
            child: Text('Personal Info', style: AppTextStyles.avenir25Black),
          ),
          CustomTextField(hint: 'Username', inputType: TextInputType.name),
          CustomTextField(hint: 'Email address', inputType: TextInputType.name),
          CustomTextField(hint: 'Phone number', inputType: TextInputType.name),
          PassFieldWithLabel(hint: 'Password'),
          PassFieldWithLabel(hint: 'Confirm password'),
        ],
      ),
    );
  }
}
