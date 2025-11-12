import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/features/profile/presentation/widgets/profile_menu_iteam.dart';
import 'package:courier_app/features/profile/presentation/widgets/switch_list_tile.dart';
import 'package:flutter/material.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 24.0, vertical: 20.0),
      child: Column(
        children: [
          ProfileMenuSwitchItem(
            icon: Icons.notifications,
            title: 'Enable Notifications',
            value: true,
            onChanged: (bool value) {},
          ),
          ProfileMenuSwitchItem(
            icon: Icons.dark_mode,
            title: 'Dark Mode',
            value: false,
            onChanged: (bool value) {},
          ),
          ProfileMenuSwitchItem(
            title: 'Arabic Language',
            icon: Icons.language,
            value: false,
            onChanged: (bool value) {},
          ),
        ],
      ),
    );
  }
}
