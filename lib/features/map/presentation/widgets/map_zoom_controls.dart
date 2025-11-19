import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';

class MapZoomControls extends StatelessWidget {
  final MapController mapController;

  const MapZoomControls({super.key, required this.mapController});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        GestureDetector(
          onTap: () {
            final currentZoom = mapController.camera.zoom;
            mapController.move(mapController.camera.center, currentZoom + 1);
          },
          child: Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(8.r),
                topRight: Radius.circular(8.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.add,
              color: context.colorScheme.onPrimary,
              size: 22.sp,
            ),
          ),
        ),
        Container(width: 40.w, height: 1.h, color: Colors.grey[300]),

        GestureDetector(
          onTap: () {
            final currentZoom = mapController.camera.zoom;
            mapController.move(mapController.camera.center, currentZoom - 1);
          },
          child: Container(
            width: 40.w,
            height: 40.w,
            decoration: BoxDecoration(
              color: context.colorScheme.surfaceContainer,
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(8.r),
                bottomRight: Radius.circular(8.r),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Icon(
              Icons.remove,
              color: context.colorScheme.onPrimary,
              size: 22.sp,
            ),
          ),
        ),
      ],
    );
  }
}
