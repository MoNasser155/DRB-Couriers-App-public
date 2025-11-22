import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/core/enums/courier_status.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class RequestsSection extends StatefulWidget {
  const RequestsSection({super.key});

  @override
  State<RequestsSection> createState() => _RequestsSectionState();
}

class _RequestsSectionState extends State<RequestsSection> {
  @override
  Widget build(BuildContext context) {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final userStatus = user?.status;
    final isBusy = userStatus == CourierStatus.busy;

    if (isBusy) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.work_outline, size: 48, color: AppColors.primaryColor),
            8.h.boxH,
            Text(
              'home.busy'.tr(),
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.grey[700],
              ),
            ),
            SizedBox(height: 8),
            Text(
              'home.status'.tr(),
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return BlocBuilder<GetAllPackagesCubit, GetAllPackagesState>(
      builder: (context, state) {
        if (state is GetAllPackagesLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is GetAllPackagesError) {
          return Center(child: Text(state.message));
        } else if (state is GetAllPackagesSuccess) {
          final packages = state.packages;
          if (state.packages.isEmpty) {
            return Center(child: Text('home.no_requests'.tr()));
          }
          final firstThree =
              packages.length > 3 ? packages.sublist(0, 3) : packages;
          return ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            separatorBuilder:
                (context, index) => Divider(
                  color: context.colorScheme.onPrimaryFixed,
                  thickness: 0.8,
                  height: 10.h,
                  indent: 20.w,
                  endIndent: 20.w,
                ),

            itemCount: firstThree.length,
            itemBuilder:
                (context, index) => PackageCard(
                  packageEntity: firstThree[index],
                  onDeleted: () {
                    setState(() {
                      packages.removeAt(index);
                    });
                  },
                ),
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
