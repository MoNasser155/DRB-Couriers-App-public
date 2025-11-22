import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/extensions/custom_sizedbox.dart';
import '../../../../../../core/shared/global_theming_cubit.dart';
import '../../../../../../core/widgets/custom_list_tile.dart';
import '../../../../../../core/widgets/custom_switsh_button.dart';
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
          child: BlocBuilder<GlobalThemingCubit, GlobalThemingState>(
            buildWhen: (previous, current) {
              return previous.themeMode != current.themeMode;
            },
            builder: (context, state) {
              final themeCubit = GlobalThemingCubit.get(context);
              return Column(
                children: [
                  CustomListTile(
                    icon: Icons.notifications_none,
                    title: 'profile.notifications'.tr(),
                    subtitle: 'profile.notifications_subtitle'.tr(),
                    showArrow: false,
                    trailing: CustomSwitchButton(
                      value: true,
                      onChanged: (value) {},
                    ),
                  ),
                  CustomListTile(
                    icon:
                        state.themeMode == ThemeMode.dark
                            ? Icons.dark_mode_outlined
                            : Icons.light_mode_outlined,
                    title:
                        state.themeMode == ThemeMode.dark
                            ? 'profile.light_mode'.tr()
                            : 'profile.dark_mode'.tr(),
                    subtitle:
                        state.themeMode == ThemeMode.dark
                            ? 'profile.light_mode_subtitle'.tr()
                            : 'profile.dark_mode_subtitle'.tr(),
                    showArrow: false,
                    trailing: CustomSwitchButton(
                      value: state.themeMode == ThemeMode.dark,
                      onChanged: (value) => themeCubit.toggleTheme(),
                    ),
                  ),
                  CustomListTile(
                    icon: Icons.location_on_outlined,
                    title: 'profile.location_services'.tr(),
                    subtitle: 'profile.location_services_subtitle'.tr(),
                    showArrow: false,
                    trailing: CustomSwitchButton(
                      value: false,
                      onChanged: (value) {},
                    ),
                  ),
                  CustomListTile(
                    icon: Icons.language_outlined,
                    title:
                        context.locale.languageCode == 'ar'
                            ? 'profile.english_language'.tr()
                            : 'profile.arabic_language'.tr(),
                    subtitle:
                        context.locale.languageCode == 'ar'
                            ? 'profile.english_language_subtitle'.tr()
                            : 'profile.arabic_language_subtitle'.tr(),
                    showArrow: false,
                    trailing: CustomSwitchButton(
                      value: context.locale.languageCode == 'ar',
                      onChanged: (value) async {
                        if (value) {
                          // Switch to Arabic
                          await context.setLocale(const Locale('ar'));
                        } else {
                          // Switch to English
                          await context.setLocale(const Locale('en'));
                        }
                      },
                    ),
                  ),
                  15.h.boxH,
                  AppTextButton(
                    textColor: AppColors.red,
                    onPressed:
                        isLoading ? () {} : () => cubit.deleteAccount(context),
                    buttonText:
                        isLoading
                            ? 'profile.deleting'.tr()
                            : 'profile.delete_account'.tr(),
                    backgroundColor: Colors.transparent,
                    borderColor: AppColors.red,
                  ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
