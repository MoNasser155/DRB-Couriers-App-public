import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/cubit/reset_passsword_cubit.dart';

class ResendCodeSection extends StatelessWidget {
  const ResendCodeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ResetPassswordCubit, ResetPassswordState>(
      buildWhen:
          (previous, current) => previous.timerSeconds != current.timerSeconds,
      builder: (context, state) {
        final cubit = ResetPassswordCubit.get(context);
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Text(
                  'Didn\'t get the code ? ',
                  style: context.textTheme.bodySmall,
                ),
                GestureDetector(
                  onTap:
                      state.timerSeconds == 0
                          ? () {
                            cubit.sendResetPasswordEmail(context);
                          }
                          : null,
                  child: Text(
                    'Re-send',
                    style: AppTextStyles.avenir12Medium.copyWith(
                      fontWeight: FontWeight.w600,
                      color:
                          state.timerSeconds == 0
                              ? AppColors.primaryColor
                              : AppColors.primaryColor.withValues(alpha: 0.5),
                    ),
                  ),
                ),
              ],
            ),
            Text(
              '0:${state.timerSeconds.toString().padLeft(2, '0')}',
              style: AppTextStyles.avenir14Regular.copyWith(
                color: AppColors.offWhite,
              ),
            ),
          ],
        );
      },
    );
  }
}
