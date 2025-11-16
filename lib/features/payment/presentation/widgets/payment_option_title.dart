import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theming/app_colors.dart';
import '../../../../core/theming/app_text_styles.dart';
import '../../../../core/widgets/custom_list_tile.dart';

class PaymentOptionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const PaymentOptionTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return CustomListTile(
      icon: icon,
      title: title,
      subtitle: subtitle,
      onTap: onTap,
      padding: EdgeInsets.symmetric(vertical: 8.h),
      titleStyle: AppTextStyles.avenir16Regular.copyWith(
        color: AppColors.white,
      ),
      subtitleStyle: AppTextStyles.avenir14Regular.copyWith(
        color: AppColors.grey400,
        fontSize: 12.sp,
      ),
    );
  }
}
