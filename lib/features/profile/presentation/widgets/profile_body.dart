import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_avatar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: context.horizontal(20.w),
        child: Column(
          children: [
            ProfileAvatar(firstName: 'Nourhan', lastName: 'Ayman'),
            12.h.boxH,
            Text('Nourhan Ayman', style: AppTextStyles.avenir24Bold),
            5.h.boxH,
            Text('nour@gmail.com', style: AppTextStyles.avenir16Regular),
            5.h.boxH,
            Divider(indent: 10.w, endIndent: 10.w, thickness: 1),
            10.h.boxH,
          ],
        ),
      ),
    );
  }
}
