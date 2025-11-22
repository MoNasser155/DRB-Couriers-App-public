import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/core/widgets/custom_refresh_indicator.dart';
import 'package:courier_app/features/profile/presentation/main_profile/presentations/widgets/profile_header.dart';
import 'package:courier_app/features/profile/presentation/main_profile/presentations/widgets/profile_menu_iteam.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/widgets/custom_dialog.dart';
import '../../../edit_profile/cubits/profile_cubit.dart';

class ProfileBody extends StatelessWidget {
  const ProfileBody({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ProfileCubit>();

    return CustomRefreshIndicator(
      onRefresh: () => cubit.loadUserProfile(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
          parent: BouncingScrollPhysics(),
        ),
        child: Padding(
          padding: context.symmetric(horizontal: 20.w, vertical: 40.h),
          child: Column(
            children: [
              BlocBuilder<ProfileCubit, ProfileState>(
                builder: (context, state) {
                  if (state is ProfileLoading) {
                    return const Center(
                      child: Padding(
                        padding: EdgeInsets.all(40.0),
                        child: CircularProgressIndicator(),
                      ),
                    );
                  }

                  if (state is ProfileError) {
                    return Center(
                      child: Column(
                        children: [
                          Text(state.message),
                          const SizedBox(height: 16),
                          AppTextButton(
                            onPressed: () => cubit.loadUserProfile(),
                            buttonText: 'profile.retry'.tr(),
                          ),
                        ],
                      ),
                    );
                  }

                  if (state is ProfileLoaded) {
                    return ProfileHeader(user: state.user);
                  }

                  if (state is ProfileUpdateSuccess) {
                    return ProfileHeader(user: state.user);
                  }

                  return Center(child: Text('profile.no_user_data'.tr()));
                },
              ),
              Divider(
                indent: 20.w,
                endIndent: 20.w,
                thickness: 1,
                color: context.colorScheme.onSecondaryFixed,
              ),
              10.h.boxH,
              ProfileMenuItem(
                titleKey: 'profile.edit_profile'.tr(),
                icon: Icons.person_outline,
                onTap: () async {
                  final result = await context.pushNamed(
                    Routes.editProfileScreen,
                  );
                  if (result == true && context.mounted) {
                    cubit.loadUserProfile();
                  }
                },
              ),
              ProfileMenuItem(
                titleKey: 'profile.vehicle_info'.tr(),
                icon: Icons.directions_car_outlined,
                onTap: () async {
                  final result = await context.pushNamed(
                    Routes.vehicleInfoScreen,
                  );
                  if (result == true && context.mounted) {
                    cubit.loadUserProfile();
                  }
                },
              ),
              ProfileMenuItem(
                icon: Icons.password_sharp,
                titleKey: 'profile.change_password'.tr(),
                onTap: () => context.pushNamed(Routes.changePasswordScreen),
              ),
              ProfileMenuItem(
                titleKey: 'profile.payments'.tr(),
                icon: Icons.payment_outlined,
                onTap: () => context.pushNamed(Routes.paymentMethodsScreen),
              ),
              ProfileMenuItem(
                titleKey: 'profile.documents'.tr(),
                icon: Icons.description_outlined,
                onTap: () => context.pushNamed(Routes.documentsScreen),
              ),
              ProfileMenuItem(
                titleKey: 'profile.settings'.tr(),
                icon: Icons.settings_outlined,
                onTap: () => context.pushNamed(Routes.settingsScreen),
              ),
              ProfileMenuItem(
                titleKey: 'profile.support_faq'.tr(),
                icon: Icons.help_outline,
                onTap: () => context.pushNamed(Routes.supportScreen),
              ),
              ProfileMenuItem(
                titleKey: 'profile.terms_conditions'.tr(),
                icon: Icons.document_scanner_outlined,
                onTap: () => context.pushNamed(Routes.termsAndConditionsScreen),
              ),
              10.h.boxH,
              AppTextButton(
                buttonText: 'profile.logout'.tr(),
                onPressed: () {
                  CustomDialog.show(
                    context: context,
                    title: 'profile.logout_title'.tr(),
                    message: 'profile.logout_message'.tr(),
                    confirmText: 'profile.logout_confirm'.tr(),
                    cancelText: 'profile.cancel'.tr(),
                    isDanger: true,
                    icon: Icons.logout_rounded,
                    onConfirm: () {
                      cubit.logout(context);
                    },
                  );
                },
                backgroundColor: Colors.transparent,
                borderColor: AppColors.primaryColor,
                textColor: AppColors.primaryColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
