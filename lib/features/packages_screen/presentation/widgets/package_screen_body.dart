import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_card.dart';
import 'package:flutter/material.dart';

class PackageScreenBody extends StatelessWidget {
  const PackageScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: context.symmetric(horizontal: 20, vertical: 12),
      child: Column(
        children: [
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: 10,
              itemBuilder: (context, index) => PackageCard(),
            ),
          ),
          verticalSpace(kBottomNavigationBarHeight * 1.7),
        ],
      ),
    );
  }
}
