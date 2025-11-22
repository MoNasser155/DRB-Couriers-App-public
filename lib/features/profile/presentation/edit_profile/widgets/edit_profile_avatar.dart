import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EditProfileAvatar extends StatelessWidget {
  final String firstName;
  final String lastName;
  final VoidCallback onTap;

  const EditProfileAvatar({
    super.key,
    required this.firstName,
    required this.lastName,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        children: [
          CircleAvatar(
            radius: 50.r,
            backgroundColor: AppColors.lightCyan,
            child: Text(
              '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'
                  .toUpperCase(),
              style: context.textTheme.displayLarge!.copyWith(
                color: context.colorScheme.onPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 32.sp,
              ),
            ),
          ),
          Positioned(
            bottom: 0,
            right: 0,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                height: 36.h,
                width: 36.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  shape: BoxShape.circle,
                  border: Border.all(
                    width: 3,
                    color: context.colorScheme.onPrimaryContainer,
                  ),
                ),
                child: Icon(
                  Icons.camera_alt,
                  color: context.colorScheme.primary,
                  size: 18.sp,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
