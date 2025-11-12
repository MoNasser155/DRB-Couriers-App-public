import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileAvatar extends StatelessWidget {
  final String firstName;
  final String lastName;
  const ProfileAvatar({
    super.key,
    required this.firstName,
    required this.lastName,
  });

  @override
  Widget build(BuildContext context) {

    return CircleAvatar(
      radius: 30.r,
      backgroundColor: AppColors.secondaryColor,
      child: Text(
        '${firstName.isNotEmpty ? firstName[0] : ''}${lastName.isNotEmpty ? lastName[0] : ''}'
            .toUpperCase(),
        style: AppTextStyles.avenir32Bold
      ),
    );
  }
}
