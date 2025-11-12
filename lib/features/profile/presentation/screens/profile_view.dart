import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';

import '../widgets/profile_body.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: ProfileBody(),
    );
  }
}
