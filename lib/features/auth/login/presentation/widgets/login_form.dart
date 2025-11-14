import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/custom_pass_filed.dart';
import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({
    super.key,
    required this.emailController,
    required this.passwordController,
  });

  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Email Field
        CustomTextField(
          controller: emailController,
          hint: 'Email Address',
          inputType: TextInputType.emailAddress,
        ),
        verticalSpace(25),
        // Password Field
        PassFieldWithLabel(hint: 'Password', controller: passwordController),
        verticalSpace(8),
        // Forgot Password Link
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: () {
              context.pushNamed(Routes.forgetPasswordScreen);
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              'Forgot Password?',
              style: AppTextStyles.avenir13Regular.copyWith(
                color: AppColors.primaryColor,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
