import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/features/package_request/presentation/widgets/location_details.dart';
import 'package:courier_app/features/package_request/presentation/widgets/location_time_line.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LocationSection extends StatelessWidget {
  const LocationSection({super.key, required this.packageEntity});
  final PackageEntity packageEntity;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        LocationTimeLine(),
        8.w.boxW,
        LocationDetails(packageEntity: packageEntity),
      ],
    );
  }
}
