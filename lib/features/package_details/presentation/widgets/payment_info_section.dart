import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentInfoSection extends StatelessWidget {
  const PaymentInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      height: 240.h,
      decoration: BoxDecoration(
        color: Color(0xFF0f2e31),
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(Icons.payment_outlined, size: 20.sp, color: AppColors.white),
              8.w.boxW,
              Text('Payment information', style: AppTextStyles.avenir15Bold),
            ],
          ),
          8.h.boxH,
          Row(
            children: [
              Icon(
                Icons.payment_outlined,
                size: 20.sp,
                color: AppColors.grey400,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Method',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text('Credit Card', style: AppTextStyles.avenir15Bold),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.grey400),
          8.h.boxH,
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconsDolarIcon,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  AppColors.grey400,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Price',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Text('\$24.99', style: AppTextStyles.avenir15Bold),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.grey400),
          8.h.boxH,
          Row(
            children: [
              Icon(Icons.check_circle, size: 20.sp, color: AppColors.grey400),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Payment Status',
                    style: AppTextStyles.avenir13Regular.copyWith(
                      color: AppColors.grey400,
                    ),
                  ),
                  8.h.boxH,
                  Container(
                    padding: context.symmetric(horizontal: 4, vertical: 4),
                    width: 35.w,
                    height: 20.h,
                    decoration: BoxDecoration(
                      color: AppColors.primaryColor,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Text('Paid', style: AppTextStyles.avenir13Regular),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
