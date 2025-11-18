import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../helpers/helper_methods/image_picker_service.dart';
import '../helpers/helper_methods/spacing.dart';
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
              color: context.colorScheme.onSecondary,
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
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSecondary.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Icon(
                    Icons.image,
                    size: 24,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
                horizontalSpace(8.w),
                Text('Pick image', style: context.textTheme.titleSmall),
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
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: context.colorScheme.onSecondary.withValues(
                      alpha: 0.1,
                    ),
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Icon(
                    Icons.camera_alt,
                    size: 24,
                    color: context.colorScheme.onSecondary,
                  ),
                ),
                horizontalSpace(8.w),
                Text('Take photo', style: context.textTheme.titleSmall),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
