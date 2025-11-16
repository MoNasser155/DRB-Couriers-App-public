import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_all_packages_cubit/get_all_packages_cubit.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PackageScreenBody extends StatelessWidget {
  const PackageScreenBody({super.key});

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
                    return const Center(child: Text("No packages found"));
                  }

                  return ListView.builder(
                    shrinkWrap: true,
                    itemCount: packages.length,
                    itemBuilder: (context, index) {
                      return PackageCard(packageEntity: packages[index]);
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
