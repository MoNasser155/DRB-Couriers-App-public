import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/constants/app_values.dart';
import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../../core/widgets/custom_list_tile.dart';
import '../cubit/settings_cubit.dart';

class SettingsBody extends StatelessWidget {
  const SettingsBody({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        final cubit = SettingsCubit.get(context);
        final isLoading = state is SettingsDeletingAccount;

        return Padding(
          padding: context.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            children: [
              CustomListTile(
                icon: Icons.notifications_none,
                title: 'Notifications',
                subtitle: 'Receive notifications for new orders',
                showArrow: false,
                trailing: Switch(value: true, onChanged: (value) {}),
              ),
              CustomListTile(
                icon: Icons.dark_mode_outlined,
                title: 'Dark Mode',
                subtitle: 'Enable dark theme for the app',
                showArrow: false,
                trailing: Switch(value: false, onChanged: (value) {}),
              ),
              CustomListTile(
                icon: Icons.location_on_outlined,
                title: 'Location Services',
                subtitle: 'Allow app to access your location',
                showArrow: false,
                trailing: Switch(value: true, onChanged: (value) {}),
              ),
              CustomListTile(
                icon: Icons.language_outlined,
                title: 'Arabic Language',
                subtitle: 'Switch app language to Arabic',
                showArrow: false,
                trailing: Switch(value: false, onChanged: (value) {}),
              ),
              15.h.boxH,
              AppTextButton(
                textColor: AppColors.red,
                onPressed:
                    isLoading ? () {} : () => cubit.deleteAccount(context),
                buttonText: isLoading ? 'Deleting...' : 'Delete Account',
                buttonHeight: 56.h,
                borderRadius: AppRadius.kRadius12,
                backgroundColor: Colors.transparent,
                borderColor: AppColors.red,
              ),
            ],
          ),
        );
      },
    );
  }
}
