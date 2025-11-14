import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/login_form.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/need_an_account_question_text.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/welcome_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/routing/routes.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
   
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              verticalSpace(50),
              // Login Image
              Image.asset(
                Assets.imagesLogin,
                height: 263.h,
                width: double.infinity,
              ),
              verticalSpace(40),
              Padding(
                padding: context.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcome Text Section
                    WelcomeText(),
                    verticalSpace(30),
                    // Login Form
                    LoginForm(
                      emailController: _emailController,
                      passwordController: _passwordController,
                    ),
                    verticalSpace(13),
                    // Sign In Button
                    AppTextButton(
                      buttonText: 'Sign In',
                      textStyle: AppTextStyles.avenir15Bold.copyWith(
                        color: AppColors.white,
                      ),
                      onPressed: () {
                        context.pushNamedAndRemoveUntil(
                          Routes.mainView,
                          predicate: (_) => false,
                        );
                      },
                    ),
                    verticalSpace(7),
                    // Need An Account Question
                    NeedAnAccountQuestionText(),
                  ],
                ),
              ),
              verticalSpace(20),
            ],
          ),
        ),
      ),
    );
  }
}
