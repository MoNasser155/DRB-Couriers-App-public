import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/auth/forget_password/presentation/widgets/resend_code_section.dart';
import 'package:courier_app/features/auth/forget_password/presentation/widgets/reset_password_description.dart';
import 'package:courier_app/features/auth/forget_password/presentation/widgets/reset_password_form.dart';
import 'package:courier_app/features/auth/forget_password/presentation/widgets/send_reset_link_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ForgetPasswordScreen extends StatefulWidget {
  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  final _emailController = TextEditingController();
  int _timerSeconds = 59;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    Future.delayed(const Duration(seconds: 1), () {
      if (mounted && _timerSeconds > 0) {
        setState(() {
          _timerSeconds--;
        });
        _startTimer();
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top Bar
              CustomAppBar(title: 'Reset your password', showBackButton: true),
              verticalSpace(40),
              // Content
              Padding(
                padding: context.symmetric(horizontal: 20.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Description Text
                    ResetPasswordDescription(),
                    verticalSpace(40),
                    // Email Field
                    ResetPasswordForm(emailController: _emailController),
                    verticalSpace(16),
                    // Resend Code Section
                    ResendCodeSection(
                      timerSeconds: _timerSeconds,
                      onResendTap: () {
                        setState(() {
                          _timerSeconds = 59;
                        });
                        _startTimer();
                      },
                    ),
                    verticalSpace(40),
                    // Send Button
                    SendResetLinkButton(
                      onPressed: () {
                        setState(() {
                          _timerSeconds = 59;
                        });
                        _startTimer();
                      },
                    ),
                    verticalSpace(20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
