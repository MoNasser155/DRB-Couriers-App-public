import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/delete_package_cubit/delete_package_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import '../../../../core/constants/app_values.dart';
import '../../../../core/widgets/app_text_button.dart';

class PackageCard extends StatelessWidget {
  const PackageCard({
    super.key,
    required this.packageEntity,
    required this.onDeleted,
  });
  final PackageEntity packageEntity;
  final VoidCallback onDeleted;

  @override
  Widget build(BuildContext context) {
    final dropOffAddress =
        packageEntity.dropOffLocation['address'] ?? 'packages.no_address'.tr();
    final dropOffCity = packageEntity.dropOffLocation['city'] ?? '';

    return Padding(
      padding: context.only(bottom: 12.h),
      child: GestureDetector(
        onTap:
            () => Navigator.pushNamed(
              context,
              Routes.packageRequestScreen,
              arguments: packageEntity,
            ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(
                  packageEntity.packageContent.isNotEmpty
                      ? packageEntity.packageContent
                      : 'packages.no_item'.tr(),
                  style: context.textTheme.titleSmall!.copyWith(
                    color: context.colorScheme.onPrimaryFixed,
                  ),
                ),
                Spacer(),
                Text(
                  packageEntity.status,
                  style: context.textTheme.labelSmall!.copyWith(
                    color: context.colorScheme.secondaryFixed,
                  ),
                ),
              ],
            ),

            Text(
              "${'packages.recipient'.tr()}: ${packageEntity.recipientInfo.name}",
              style: context.textTheme.bodySmall,
            ),
            8.h.boxH,
            Row(
              children: [
                Container(
                  width: 32.w,
                  height: 32.h,
                  decoration: BoxDecoration(
                    color: context.secondaryContainer,
                    shape: BoxShape.rectangle,
                    borderRadius: BorderRadius.circular(4.r),
                  ),
                  child: Center(
                    child: SvgPicture.asset(
                      Assets.iconsMotorcycle,
                      colorFilter: ColorFilter.mode(
                        context.colorScheme.onPrimary,
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                ),
                8.w.boxW,
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          Assets.iconsLocation,
                          colorFilter: ColorFilter.mode(
                            AppColors.primaryColor,
                            BlendMode.srcIn,
                          ),
                        ),
                        4.w.boxW,
                        Text(
                          'packages.drop_off'.tr(),
                          style: context.textTheme.labelSmall!.copyWith(
                            color: context.colorScheme.secondaryFixed,
                          ),
                        ),
                      ],
                    ),
                    8.h.boxH,
                    Text(
                      "$dropOffAddress, $dropOffCity",
                      style: context.textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ),
            12.h.boxH,
            Row(
              spacing: AppSpacing.h16,
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Expanded(
                  child: BlocConsumer<DeletePackageCubit, DeletePackageState>(
                    listener: (context, state) {
                      if (state is DeletePackageSuccess) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                        onDeleted(); // Remove item from list
                      } else if (state is DeletePackageFailure) {
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(state.message)));
                      }
                    },
                    builder: (context, state) {
                      if (state is DeletePackageLoading) {
                        return Center(child: CircularProgressIndicator());
                      }
                      return AppTextButton(
                        buttonText: 'packages.reject'.tr(),
                        onPressed: () {
                          context.read<DeletePackageCubit>().deletePackage(
                            packageEntity.packageId,
                          );
                        },
                        textColor: context.colorScheme.onPrimaryFixed,
                        backgroundColor: context.secondaryContainer,
                        borderColor: Colors.transparent,
                      );
                    },
                  ),
                ),
                Expanded(
                  child: AppTextButton(
                    buttonText: 'packages.accept'.tr(),
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        Routes.packageRequestScreen,
                        arguments: packageEntity,
                      );
                    },
                  ),
                ),
              ],
            ),

            //Spacer(flex: 3),
            // PackagesDevider(),
          ],
        ),
      ),
    );
  }
}
