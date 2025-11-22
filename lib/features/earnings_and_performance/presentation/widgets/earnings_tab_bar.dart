import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';

class EarningsTabBar extends StatelessWidget {
  final int currentPage;
  final Function(int) onTabTapped;

  const EarningsTabBar({
    super.key,
    required this.currentPage,
    required this.onTabTapped,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 24.w),
      padding: EdgeInsets.all(8.w),
      decoration: BoxDecoration(
        color: context.primaryContainer,
        borderRadius: BorderRadius.circular(8.r),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onTabTapped(0),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color:
                      currentPage == 0
                          ? AppColors.primaryColor
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  'earnings.title'.tr(),
                  style: context.textTheme.bodyMedium!.copyWith(
                    color:
                        currentPage == 0
                            ? AppColors.white
                            : context.colorScheme.secondaryFixed,
                    fontWeight:
                        currentPage == 0 ? FontWeight.w900 : FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onTabTapped(1),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color:
                      currentPage == 1
                          ? AppColors.primaryColor
                          : Colors.transparent,
                  borderRadius: BorderRadius.circular(4.r),
                ),
                child: Text(
                  'earnings.performance'.tr(),
                  style: context.textTheme.bodyMedium!.copyWith(
                    color:
                        currentPage == 1
                            ? AppColors.white
                            : context.colorScheme.secondaryFixed,
                    fontWeight:
                        currentPage == 1 ? FontWeight.w900 : FontWeight.w700,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
