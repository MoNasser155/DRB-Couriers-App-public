import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:async';
import '../../../../../core/helpers/helper_methods/spacing.dart';
import '../../../../../core/routing/routes.dart';
import '../../../../../core/theming/app_colors.dart';
import '../../../../../core/theming/app_text_styles.dart';

class ResetPasswordPopup extends StatefulWidget {
  const ResetPasswordPopup({
    super.key,
    required this.title,
    required this.subTitle,
  });
  final String title, subTitle;
  @override
  State<ResetPasswordPopup> createState() => _ResetPasswordPopupState();

  static Future<bool?> show({
    required BuildContext context,
    required String title,
    required String subTitle,
  }) {
    return showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder:
          (context) => ResetPasswordPopup(title: title, subTitle: subTitle),
    );
  }
}

class _ResetPasswordPopupState extends State<ResetPasswordPopup> {
  static const int totalDuration = 4;
  double remainingTime = totalDuration.toDouble();
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(Duration(milliseconds: 50), (timer) {
      setState(() {
        remainingTime -= 0.05;
      });

      if (remainingTime <= 0) {
        timer.cancel();
        _navigateToLogin();
      }
    });
  }

  void _navigateToLogin() {
    if (mounted) {
      Navigator.of(
        context,
      ).pushNamedAndRemoveUntil(Routes.loginScreen, (route) => false);
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    double progress = remainingTime / totalDuration;

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppColors.darkScaffoldBackgroundColor,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: EdgeInsets.all(12.r),
              decoration: BoxDecoration(
                color: AppColors.primaryColor.withValues(alpha: 0.23),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.task_alt_rounded,
                color: AppColors.primaryColor,
                size: 40,
              ),
            ),
            verticalSpace(12),
            Center(
              child: Text(
                widget.title,
                style: AppTextStyles.avenir20Bold.copyWith(
                  color: AppColors.white,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text(widget.subTitle, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            Column(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 8,
                    backgroundColor: AppColors.offWhite.withValues(alpha: 0.2),
                    valueColor: AlwaysStoppedAnimation<Color>(
                      AppColors.primaryColor,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
