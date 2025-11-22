import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_card.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PackageScreenBody extends StatefulWidget {
  const PackageScreenBody({super.key});

  @override
  State<PackageScreenBody> createState() => _PackageScreenBodyState();
}

class _PackageScreenBodyState extends State<PackageScreenBody> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          Expanded(
            child: BlocBuilder<GetAllPackagesCubit, GetAllPackagesState>(
              builder: (context, state) {
                if (state is GetAllPackagesLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is GetAllPackagesError) {
                  return Center(child: Text(state.message));
                } else if (state is GetAllPackagesSuccess) {
                  final packages = state.packages;

                  if (packages.isEmpty) {
                    return Center(
                      child: Text('packages.no_packages_found'.tr()),
                    );
                  }

                  return ListView.separated(
                    shrinkWrap: true,
                    itemCount: packages.length,
                    separatorBuilder:
                        (context, index) => Divider(
                          color: context.colorScheme.onPrimaryFixed,
                          thickness: 0.8,
                          height: 10.h,
                          indent: 20.w,
                          endIndent: 20.w,
                        ),
                    itemBuilder: (context, index) {
                      return PackageCard(
                        packageEntity: packages[index],
                        onDeleted: () {
                          setState(() {
                            packages.removeAt(index);
                          });
                        },
                      );
                    },
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
          verticalSpace(kBottomNavigationBarHeight * 1.7),
        ],
      ),
    );
  }
}
