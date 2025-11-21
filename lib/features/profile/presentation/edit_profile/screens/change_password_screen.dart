import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/widgets/change_password_button.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/widgets/change_password_form.dart';
import 'package:courier_app/features/profile/presentation/edit_profile/widgets/password_requirement_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/di/services_locator.dart';
import '../cubits/change_password_cubit.dart';

class ChangePasswordScreen extends StatelessWidget {
  const ChangePasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ChangePasswordCubit>(),
      child: const _ChangePasswordScreenBody(),
    );
  }
}

class _ChangePasswordScreenBody extends StatefulWidget {
  const _ChangePasswordScreenBody();

  @override
  State<_ChangePasswordScreenBody> createState() =>
      _ChangePasswordScreenBodyState();
}

class _ChangePasswordScreenBodyState extends State<_ChangePasswordScreenBody> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChangePasswordCubit, ChangePasswordState>(
      builder: (context, state) {
        final cubit = context.read<ChangePasswordCubit>();
        final isLoading = state is ChangePasswordLoading;

        return Scaffold(
          appBar: CustomAppBar(
            title: 'profile.change_password_title'.tr(),
            showBackButton: true,
          ),
          body: SafeArea(
            child: Padding(
              padding: context.symmetric(horizontal: AppPadding.pf20),
              child: Form(
                key: cubit.passwordFormKey,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            verticalSpace(12),
                            PasswordRequirementText(),
                            verticalSpace(12),
                            ChangePasswordForm(
                              oldPasswordController:
                                  cubit.currentPasswordController,
                              newPasswordController:
                                  cubit.newPasswordController,
                              confirmPasswordController:
                                  cubit.confirmPasswordController,
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: context.only(bottom: 16.h),
                      child: ChangePasswordButton(
                        isLoading: isLoading,
                        onPressed:
                            isLoading
                                ? () {}
                                : () => cubit.changePassword(context),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
