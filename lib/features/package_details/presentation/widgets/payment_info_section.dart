import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentInfoSection extends StatelessWidget {
  const PaymentInfoSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final isPaid = packageEntity.paymentStatus.toLowerCase() == 'paid';
    final statusColor = isPaid ? AppColors.primaryColor : AppColors.red;
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      height: 250.h,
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
                  Text(
                    packageEntity.paymentMethod,
                    style: AppTextStyles.avenir15Bold,
                  ),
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
                  Text(
                    '${packageEntity.price}',
                    style: AppTextStyles.avenir15Bold,
                  ),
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
                    width: 70.w,
                    height: 30.h,
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        packageEntity.paymentStatus,
                        style: AppTextStyles.avenir13Regular,
                      ),
                    ),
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
