import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/widgets/app_text_button.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/delete_package_cubit/delete_package_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_values.dart';
import '../../../../core/routing/routes.dart';

class ButtonsSection extends StatelessWidget {
  const ButtonsSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      spacing: AppSpacing.h16,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: BlocConsumer<DeletePackageCubit, DeletePackageState>(
            listener: (context, state) {
              if (state is DeletePackageSuccess) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));

                Navigator.pop(context, Routes.homeScreen);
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
                onPressed: () {
                  context.read<DeletePackageCubit>().deletePackage(
                    packageEntity.packageId,
                  );
                },
                borderColor: Colors.transparent,
                backgroundColor: context.secondaryContainer,
                textColor: AppColors.primaryColor,
                buttonText: 'packages.reject'.tr(),
              );
            },
          ),
        ),
        Spacer(),
        Expanded(
          child: AppTextButton(
            onPressed: () {
              Navigator.pushNamed(
                context,
                Routes.packageDetailsScreen,
                arguments: packageEntity, // Pass the selected package
              );
            },
            backgroundColor: AppColors.primaryColor,
            textColor: AppColors.white,
            buttonText: 'packages.accept'.tr(),
          ),
        ),
      ],
    );
  }
}
