import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/helpers/helper_methods/validators.dart';
import '../../../../../../core/widgets/custom_pass_filed.dart';
import '../../../../../../core/widgets/custom_text_field.dart';
import '../../cubits/cubit/sign_up_cubit.dart';

class SignUpPersonalInfo extends StatelessWidget {
  const SignUpPersonalInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppPadding.pf20),
      child: BlocBuilder<SignUpCubit, SignUpState>(
        builder: (context, state) {
          final cubit = SignUpCubit.get(context);
          return Form(
            key: cubit.personalInfoFormKey,
            child: Column(
              spacing: AppSpacing.v8,
              children: [
                Center(
                  child: Text(
                    'auth.personal_info'.tr(),
                    style: context.textTheme.displaySmall,
                  ),
                ),
                CustomTextField(
                  hint: 'auth.username'.tr(),
                  inputType: TextInputType.name,
                  controller: cubit.usernameController,
                  validate: (val) {
                    return Validators.validateEmpty(val);
                  },
                ),
                CustomTextField(
                  hint: 'auth.email_address'.tr(),
                  inputType: TextInputType.name,
                  controller: cubit.emailController,
                  validate: (val) {
                    return Validators.validateEmail(val!);
                  },
                ),
                CustomTextField(
                  hint: 'auth.phone_number'.tr(),
                  inputType: TextInputType.name,
                  controller: cubit.phoneController,
                  validate: (val) {
                    return Validators.validatePhone(val!);
                  },
                ),
                PassFieldWithLabel(
                  hint: 'auth.password'.tr(),
                  controller: cubit.passwordController,
                  validate: (val) {
                    return Validators.validatePassword(val!);
                  },
                ),
                PassFieldWithLabel(
                  hint: 'auth.confirm_password'.tr(),
                  controller: cubit.confirmPasswordController,
                  validate: (val) {
                    return Validators.validateConfirmPassword(
                      val!,
                      cubit.passwordController.text,
                    );
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
