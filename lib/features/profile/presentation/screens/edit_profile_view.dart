import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:flutter/material.dart';
import '../widgets/edit_profile_body.dart';

class EditProfileView extends StatelessWidget {
  const EditProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Edit Profile', showBackButton: true),
      body: EditProfileBody(),
    );
  }
}
