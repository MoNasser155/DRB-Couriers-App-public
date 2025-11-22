import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

import '../../../../core/theming/app_colors.dart';

class MapMarkersLayer extends StatelessWidget {
  final LatLng myLocation;
  final LatLng packageLocation;
  final LatLng destinationLocation;

  const MapMarkersLayer({
    super.key,
    required this.myLocation,
    required this.packageLocation,
    required this.destinationLocation,
  });

  @override
  Widget build(BuildContext context) {
    return MarkerLayer(
      markers: [
        Marker(
          point: myLocation,
          width: 20.w,
          height: 20.h,
          child: Container(
            width: 16.w,
            height: 16.w,
            decoration: BoxDecoration(
              color: AppColors.primaryColor,
              shape: BoxShape.circle,
              border: Border.all(color: Colors.white, width: 2.w),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF006970).withValues(alpha: 0.4),
                  blurRadius: 8,
                  spreadRadius: 3,
                ),
              ],
            ),
          ),
        ),

        Marker(
          point: packageLocation,
          width: 65.w,
          height: 55.h,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(4.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.inventory_2,
                  color: context.colorScheme.secondary,
                  size: 18.sp,
                ),
              ),
              SizedBox(height: 3.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: context.colorScheme.surfaceContainer,
                  borderRadius: BorderRadius.circular(2.r),
                ),
                child: Text(
                  'map.pick_up'.tr(),
                  style: context.textTheme.labelSmall!.copyWith(
                    color: context.colorScheme.secondary,
                    fontSize: 9.sp,
                  ),
                ),
              ),
            ],
          ),
        ),

        Marker(
          point: destinationLocation,
          width: 75.w,
          height: 55.h,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 32.w,
                height: 32.w,
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(4.r),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.2),
                      blurRadius: 3,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.home,
                  color: context.colorScheme.onPrimary,
                  size: 18.sp,
                ),
              ),
              SizedBox(height: 3.h),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 3.h),
                decoration: BoxDecoration(
                  color: AppColors.primaryColor,
                  borderRadius: BorderRadius.circular(2.r),
                ),
                child: Text(
                  'map.drop_off'.tr(),
                  style: context.textTheme.labelSmall!.copyWith(
                    color: context.colorScheme.onPrimary,
                    fontSize: 9.sp,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
