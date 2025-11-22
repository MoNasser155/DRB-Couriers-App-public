import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/core/widgets/custom_pass_filed.dart';
import 'package:courier_app/core/widgets/custom_text_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/helpers/helper_methods/validators.dart';
import '../cubits/cubit/login_cubit.dart';

class LoginForm extends StatelessWidget {
  const LoginForm({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginCubit, LoginState>(
      buildWhen: (previous, current) {
        return previous.status != current.status;
      },
      builder: (context, state) {
        final cubit = LoginCubit.get(context);
        return Form(
          key: cubit.formKey,
          child: Column(
            children: [
              // Email Field
              CustomTextField(
                controller: cubit.emailController,
                hint: 'auth.email_address'.tr(),
                inputType: TextInputType.emailAddress,
                validate: (val) {
                  return Validators.validateEmail(val);
                },
              ),
              verticalSpace(25),
              // Password Field
              PassFieldWithLabel(
                hint: 'auth.password'.tr(),
                controller: cubit.passwordController,
                validate: (val) {
                  return Validators.validateLoginPassword(val);
                },
              ),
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
                    'auth.forgot_password'.tr(),
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.primaryColor,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
