import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/features/auth/login/presentation/cubits/cubit/login_cubit.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/login_form.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/need_an_account_question_text.dart';
import 'package:courier_app/features/auth/login/presentation/widgets/welcome_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/di/services_locator.dart';
import '../../../../../core/enums/state_status.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<LoginCubit>(),
      child: Scaffold(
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
                      LoginForm(),
                      verticalSpace(13),
                      // Sign In Button
                      BlocBuilder<LoginCubit, LoginState>(
                        buildWhen: (previous, current) {
                          return previous.status != current.status;
                        },
                        builder: (context, state) {
                          final cubit = LoginCubit.get(context);
                          return AppTextButton(
                            isLoading: state.status == StateStatus.loading,
                            buttonText: 'onboarding.sign_in'.tr(),
                            textStyle: AppTextStyles.avenir15Bold.copyWith(
                              color: AppColors.white,
                            ),
                            onPressed: () {
                              cubit.login(context);
                            },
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
      ),
    );
  }
}
