import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';

class ResendCodeSection extends StatelessWidget {
  const ResendCodeSection({
    super.key,
    required this.timerSeconds,
    required this.onResendTap,
  });

  final int timerSeconds;
  final VoidCallback onResendTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Text(
              'Didn\'t get the code ? ',
              style: AppTextStyles.avenir14Regular.copyWith(
                color: AppColors.offWhite,
              ),
            ),
            GestureDetector(
              onTap: timerSeconds == 0 ? onResendTap : null,
              child: Text(
                'Re-send',
                style: AppTextStyles.avenir14Bold.copyWith(
                  color: timerSeconds == 0
                      ? AppColors.primaryColor
                      : AppColors.primaryColor.withValues(alpha: 0.5),
                ),
              ),
            ),
          ],
        ),
        Text(
          '0:${timerSeconds.toString().padLeft(2, '0')}',
          style: AppTextStyles.avenir14Regular.copyWith(
            color: AppColors.offWhite,
          ),
        ),
      ],
    );
  }
}

