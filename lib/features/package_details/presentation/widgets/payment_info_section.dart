import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class PaymentInfoSection extends StatelessWidget {
  const PaymentInfoSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    final isPaid = packageEntity.paymentStatus.toLowerCase() == 'paid';
    final statusColor =
        isPaid
            ? AppColors.primaryColor.withValues(alpha: 0.6)
            : AppColors.red.withValues(alpha: 0.6);
    return Container(
      padding: context.symmetric(horizontal: 12, vertical: 20),
      width: double.infinity.w,
      decoration: BoxDecoration(
        color: context.cardContainer,
        shape: BoxShape.rectangle,
        borderRadius: BorderRadius.circular(4.r),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Icon(
                Icons.payment_outlined,
                size: 20.sp,
                color: AppColors.primaryColor,
              ),
              8.w.boxW,
              Text(
                'packages.payment_information'.tr(),
                style: context.textTheme.titleMedium?.copyWith(
                  color: context.colorScheme.onPrimary,
                ),
              ),
            ],
          ),
          8.h.boxH,
          Row(
            children: [
              Icon(
                Icons.payment_outlined,
                size: 20.sp,
                color: AppColors.primaryColor,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.payment_method'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    packageEntity.paymentMethod,
                    style: context.textTheme.titleSmall!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.primaryColor),
          8.h.boxH,
          Row(
            children: [
              SvgPicture.asset(
                Assets.iconsDolarIcon,
                width: 20.w,
                height: 20.h,
                colorFilter: ColorFilter.mode(
                  AppColors.primaryColor,
                  BlendMode.srcIn,
                ),
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.price'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Text(
                    '${packageEntity.price}',
                    style: context.textTheme.titleSmall!.copyWith(
                      color: context.colorScheme.onPrimary,
                    ),
                  ),
                ],
              ),
            ],
          ),
          8.h.boxH,
          Devider(color: AppColors.primaryColor),
          8.h.boxH,
          Row(
            children: [
              Icon(
                isPaid ? Icons.check_circle : Icons.cancel,
                size: 20.sp,
                color: isPaid ? AppColors.primaryColor : AppColors.red,
              ),
              8.w.boxW,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'packages.payment_status'.tr(),
                    style: context.textTheme.titleMedium?.copyWith(
                      color: context.colorScheme.secondaryFixed,
                      fontSize: 13.sp,
                    ),
                  ),
                  8.h.boxH,
                  Container(
                    padding: context.symmetric(horizontal: 8, vertical: 6),
                    decoration: BoxDecoration(
                      color: statusColor,
                      shape: BoxShape.rectangle,
                      borderRadius: BorderRadius.circular(4.r),
                    ),
                    child: Center(
                      child: Text(
                        packageEntity.paymentStatus,
                        style: context.textTheme.titleSmall!.copyWith(
                          color: context.colorScheme.onPrimary,
                        ),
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
