import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/di/services_locator.dart';
import '../../../../core/enums/state_status.dart';
import '../../../../core/helpers/helper_methods/validators.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/app_text_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import 'cubits/cubit/reset_passsword_cubit.dart';
import 'widgets/resend_code_section.dart';
import 'widgets/reset_password_description.dart';

class ForgetPasswordScreen extends StatelessWidget {
  const ForgetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ResetPassswordCubit>()..timer(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'Reset your password',
          showBackButton: true,
        ),
        body: Padding(
          padding: context.symmetric(horizontal: AppPadding.pf20),
          child: BlocBuilder<ResetPassswordCubit, ResetPassswordState>(
            builder: (context, state) {
              final cubit = ResetPassswordCubit.get(context);
              return Form(
                key: cubit.formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    verticalSpace(12),
                    // Description Text
                    ResetPasswordDescription(),
                    verticalSpace(40),
                    // Email Field
                    CustomTextField(
                      controller: cubit.emailController,
                      hint: 'Email address',
                      inputType: TextInputType.emailAddress,
                      validate: (val) {
                        return Validators.validateEmail(val);
                      },
                    ),
                    verticalSpace(16),
                    // Resend Code Section
                    ResendCodeSection(),
                    verticalSpace(40),
                    // Send Button
                    AppTextButton(
                      isLoading: state.status == StateStatus.loading,
                      buttonText: 'Send',
                      textStyle: AppTextStyles.buttonTextStyle,
                      onPressed: () {
                        cubit.sendResetPasswordEmail(context);
                      },
                    ),
                    verticalSpace(20),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
