import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/profile/presentation/widgets/settings_body.dart';
import 'package:flutter/material.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Settings', showBackButton: true),
      backgroundColor: AppColors.darkScaffoldBackgroundColor,
      body: SettingsBody(),
    );
  }
}
