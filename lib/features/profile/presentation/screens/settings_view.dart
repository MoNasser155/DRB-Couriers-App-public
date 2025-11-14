import 'package:courier_app/features/profile/presentation/widgets/settings_body.dart';
import 'package:flutter/material.dart';

import '../../../../core/widgets/custom_appbar.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Settings', showBackButton: true),
      //appBar: AppBar(title: Text('Settings')),
      body: SettingsBody(),
    );
  }
}
