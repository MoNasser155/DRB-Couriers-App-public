import 'package:courier_app/features/home_view/presentations/widgets/devider.dart';
import 'package:courier_app/features/packages_screen/presentation/widgets/package_card.dart';
import 'package:flutter/material.dart';

class RequestsSection extends StatelessWidget {
  const RequestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => Devider(),
      itemCount: 5,
      itemBuilder: (context, index) => PackageCard(),
    );
  }
}
