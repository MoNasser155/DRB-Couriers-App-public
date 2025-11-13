import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/profile/presentation/widgets/support_body.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_appbar.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Support', showBackButton: true),
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: const SupportBody(),
    );
  }
}
