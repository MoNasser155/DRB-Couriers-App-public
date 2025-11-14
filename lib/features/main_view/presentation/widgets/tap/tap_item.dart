import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/constants/app_values.dart';
import '../../../data/models/bottom_sheet_model.dart';
import 'tap_icon.dart';
import 'tap_label.dart';

class TabItem extends StatelessWidget {
  const TabItem({
    super.key,
    required this.index,
    required this.config,
    required this.isSelected,
    required this.onTap,
  });

  final int index;
  final BottomSheetModel config;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(50),
      child: Container(
        padding: AppPadding.horizontalPadding,
        child: Column(
          spacing: AppSpacing.v4,
          mainAxisSize: MainAxisSize.min,
          children: [
            TabIcon(icon: config.icon, isSelected: isSelected),
            TabLabel(label: config.label, isSelected: isSelected),
            verticalSpace(2.h),
          ],
        ),
      ),
    );
  }
}
