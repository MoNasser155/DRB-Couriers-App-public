import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../helpers/helper_methods/image_picker_service.dart';
import '../helpers/helper_methods/spacing.dart';
import '../theming/app_colors.dart';
import '../theming/app_text_styles.dart';
import 'default_sheet_body.dart';

class ChooseImageSourceSheet extends StatelessWidget {
  const ChooseImageSourceSheet({super.key});

  @override
  Widget build(BuildContext context) {
    final ImagePickerService imagePickerService = ImagePickerService();
    return DefaultSheetBody(
      child: Column(
        children: [
          Container(
            width: 80.w,
            height: 5.h,
            decoration: BoxDecoration(
              color: AppColors.secondaryColor,
              borderRadius: BorderRadius.circular(20.r),
            ),
          ),
          verticalSpace(10.h),

          TextButton(
            style: TextButton.styleFrom(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12.h),
            ),
            onPressed: () {
              imagePickerService.pickFromGallery();
            },
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.grey100.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Icon(
                    Icons.image,
                    size: 24,
                    color: AppColors.primaryColor,
                  ),
                ),
                horizontalSpace(8.w),
                Text(
                  'Pick image',
                  style: AppTextStyles.avenir16Regular.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          TextButton(
            style: TextButton.styleFrom(
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12.h),
            ),
            onPressed: () {
              imagePickerService.pickFromCamera();
            },
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: AppColors.grey100.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 24,
                    color: AppColors.primaryColor,
                  ),
                ),
                horizontalSpace(8.w),
                Text(
                  'Take photo',
                  style: AppTextStyles.avenir16Regular.copyWith(
                    color: AppColors.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
