import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class BalanceSection extends StatelessWidget {
  const BalanceSection({
    super.key,
    required this.balance,
    required this.isBalanceVisible,
    required this.onTap,
  });
  final double balance;
  final bool isBalanceVisible;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(horizontal: 20, vertical: 12),
      width: double.infinity.w,
      height: 91.h,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4),
        color: AppColors.darkGray,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Available balance', style: AppTextStyles.ttNorms12Regular),
          // SizedBox(height: 8.h),
          8.h.boxH,
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 22),
                child: SvgPicture.asset(
                  Assets.iconsDolarIcon,
                  width: 9.w,
                  height: 15.h,
                  colorFilter: const ColorFilter.mode(
                    AppColors.white,
                    BlendMode.srcIn,
                  ),
                ),
              ),
              8.w.boxW,
              Text(
                isBalanceVisible ? balance.toStringAsFixed(2) : '••••••',
                style: AppTextStyles.avenir30Black.copyWith(
                  color: AppColors.white,
                ),
              ),
              8.w.boxW,
              GestureDetector(
                onTap: onTap,
                child: Icon(
                  isBalanceVisible ? Icons.visibility : Icons.visibility_off,
                  color: AppColors.white,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
