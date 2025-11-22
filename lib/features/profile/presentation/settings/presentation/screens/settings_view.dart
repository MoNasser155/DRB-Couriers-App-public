import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/widgets/custom_appbar.dart';
import '../cubit/settings_cubit.dart';
import '../widgets/settings_body.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SettingsCubit>(),
      child: Scaffold(
        appBar: CustomAppBar(
          title: 'profile.settings_title'.tr(),
          showBackButton: true,
        ),
        body: SettingsBody(),
      ),
    );
  }
}
