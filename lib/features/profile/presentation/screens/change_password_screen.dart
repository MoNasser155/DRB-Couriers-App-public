import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/profile/presentation/widgets/change_password_button.dart';
import 'package:courier_app/features/profile/presentation/widgets/change_password_form.dart';
import 'package:courier_app/features/profile/presentation/widgets/password_requirement_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final _oldPasswordController = TextEditingController();
  final _newPasswordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      appBar: CustomAppBar(title: 'Reset your password', showBackButton: true),
      body: SafeArea(
        child: Padding(
          padding: context.symmetric(horizontal: AppPadding.pf20),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      verticalSpace(12),
                      // Password Requirement Text
                      PasswordRequirementText(),
                      verticalSpace(12),
                      // Change Password Form
                      ChangePasswordForm(
                        oldPasswordController: _oldPasswordController,
                        newPasswordController: _newPasswordController,
                        confirmPasswordController: _confirmPasswordController,
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: context.only(bottom: 16.h),
                child: ChangePasswordButton(onPressed: () {}),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
