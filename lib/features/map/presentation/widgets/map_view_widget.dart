import 'package:courier_app/core/routing/routes.dart' show Routes;
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'circular_back_button.dart';
import 'map_zoom_controls.dart';
import 'delivery_bottom_sheet.dart';
import 'map_markers_layer.dart';

class MapViewWidget extends StatelessWidget {
  final MapController mapController;
  final List<LatLng> routePoints;
  final LatLng myLocation;
  final LatLng packageLocation;
  final LatLng destinationLocation;
  final PackageEntity packageEntity;

  const MapViewWidget({
    super.key,
    required this.mapController,
    required this.routePoints,
    required this.myLocation,
    required this.packageLocation,
    required this.destinationLocation,
    required this.packageEntity,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          FlutterMap(
            mapController: mapController,
            options: MapOptions(
              initialCenter: LatLng(31.0427, 31.3838),
              initialZoom: 14.5,
              minZoom: 12.0,
              maxZoom: 20.0,
              interactionOptions: const InteractionOptions(
                flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
              ),
            ),
            children: [
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'com.example.courier_app',
              ),

              PolylineLayer(
                polylines: [
                  Polyline(
                    points: routePoints,
                    color: const Color(0xFFFF6B35),
                    strokeWidth: 5.0,
                  ),
                ],
              ),

              MapMarkersLayer(
                myLocation: myLocation,
                packageLocation: packageLocation,
                destinationLocation: destinationLocation,
              ),
            ],
          ),

          Positioned(
            left: 16.w,
            top: 50.h,
            child: CircularBackButton(
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),

          Positioned(
            right: 16.w,
            bottom: 280.h,
            child: MapZoomControls(mapController: mapController),
          ),

          Positioned(
            bottom: 20.h,
            left: 0,
            right: 0,
            child: DeliveryBottomSheet(
              packageEntity: packageEntity,
              driverName: 'Davidson Edgar',
              driverInitials: 'DE',
              totalDeliveries: 20,
              rating: 4.1,
              packageType: 'Electronics/Gadgets',
              recipientName: 'Paul Pogba',
              recipientPhone: '+41686869641',
              onStartDelivery: () {
                // push to delivery in progress screen
                Navigator.of(
                  context,
                ).pushNamed(Routes.deliveryInProgressScreen);
              },
            ),
          ),
        ],
      ),
    );
  }
}
