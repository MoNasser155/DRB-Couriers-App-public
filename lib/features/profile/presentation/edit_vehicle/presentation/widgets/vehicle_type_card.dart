import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/enums/vehicle_type.dart';
import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VehicleTypeCard extends StatelessWidget {
  final VehicleType vehicleType;
  final bool isSelected;
  final VoidCallback onTap;

  const VehicleTypeCard({
    super.key,
    required this.vehicleType,
    required this.isSelected,
    required this.onTap,
  });

  String getVehicleIcon() {
    switch (vehicleType) {
      case VehicleType.motorcycle:
        return Assets.iconsMotorcycle;
      case VehicleType.car:
        return Assets.iconsCar;
      case VehicleType.van:
        return Assets.iconsVan;
      case VehicleType.truck:
      case VehicleType.bus:
        return Assets.iconsVan;
    }
  }

  String getVehicleLabel() {
    switch (vehicleType) {
      case VehicleType.motorcycle:
        return 'Motorcycle';
      case VehicleType.car:
        return 'Car';
      case VehicleType.van:
        return 'Van';
      case VehicleType.truck:
        return 'Truck';
      case VehicleType.bus:
        return 'Bus';
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 14.w),
        decoration: BoxDecoration(
          color:
              isSelected
                  ? context.secondaryContainer
                  : context.colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12.r),
          border: Border.all(
            color:
                isSelected
                    ? context.colorScheme.outline
                    : context.colorScheme.shadow,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              getVehicleIcon(),
              height: 35.h,
              width: 40.w,
              colorFilter: ColorFilter.mode(
                isSelected
                    ? context.colorScheme.secondary
                    : context.colorScheme.secondaryFixed,
                BlendMode.srcIn,
              ),
            ),
            10.h.boxH,
            Text(
              getVehicleLabel(),
              style: AppTextStyles.avenir14Regular.copyWith(
                color:
                    isSelected
                        ? context.colorScheme.secondary
                        : context.colorScheme.secondaryFixed,
                fontWeight: isSelected ? FontWeight.w800 : FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
