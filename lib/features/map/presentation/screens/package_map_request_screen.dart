import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:dio/dio.dart';

class PackageMapRequestScreen extends StatefulWidget {
  const PackageMapRequestScreen({super.key});

  @override
  State<PackageMapRequestScreen> createState() =>
      _PackageMapRequestScreenState();
}

class _PackageMapRequestScreenState extends State<PackageMapRequestScreen> {
  List<LatLng> routePoints = [];
  bool isLoadingRoute = true;
  final dio = Dio();
  final MapController mapController = MapController();

  @override
  void initState() {
    super.initState();
    _fetchRoute();
  }

  Future<void> _fetchRoute() async {
    // 3 Main Locations on actual streets in Mansoura, Egypt:
    final myLocation = LatLng(31.0364, 31.3777);
    final packageLocation = LatLng(31.0420, 31.3820);
    final destinationLocation = LatLng(31.0490, 31.3900);

    try {
      // OSRM API endpoint - using public demo server
      final url =
          'https://router.project-osrm.org/route/v1/driving/${myLocation.longitude},${myLocation.latitude};${packageLocation.longitude},${packageLocation.latitude};${destinationLocation.longitude},${destinationLocation.latitude}?overview=full&geometries=geojson';

      final response = await dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final coordinates =
            data['routes'][0]['geometry']['coordinates'] as List;

        setState(() {
          routePoints =
              coordinates
                  .map(
                    (coord) => LatLng(coord[1] as double, coord[0] as double),
                  )
                  .toList();
          isLoadingRoute = false;
        });
      } else {
        // Fallback to simple route if API fails
        setState(() {
          routePoints = [myLocation, packageLocation, destinationLocation];
          isLoadingRoute = false;
        });
      }
    } catch (e) {
      // Fallback to simple route on error
      setState(() {
        routePoints = [myLocation, packageLocation, destinationLocation];
        isLoadingRoute = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // 3 Main Locations on actual streets in Mansoura, Egypt:
    final myLocation = LatLng(31.0364, 31.3777);
    final packageLocation = LatLng(31.0420, 31.3820);
    final destinationLocation = LatLng(31.0490, 31.3900);

    return Scaffold(
      body:
          isLoadingRoute
              ? const Center()
              : Stack(
                children: [
                  // Flutter Map - Minimal style
                  FlutterMap(
                    mapController: mapController,
                    options: MapOptions(
                      initialCenter: LatLng(
                        31.0427,
                        31.3838,
                      ), // Center of route in Mansoura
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
                      // Route Polyline - Following streets
                      PolylineLayer(
                        polylines: [
                          Polyline(
                            points: routePoints,
                            color: const Color(0xFFFF6B35),
                            strokeWidth: 5.0,
                          ),
                        ],
                      ),
                      // Markers Layer
                      MarkerLayer(
                        markers: [
                          // 1. My Location Marker (Small Circle - Driver position)
                          Marker(
                            point: myLocation,
                            width: 20.w,
                            height: 20.h,
                            child: Container(
                              width: 16.w,
                              height: 16.w,
                              decoration: BoxDecoration(
                                color: const Color(0xFF006970),
                                shape: BoxShape.circle,
                                border: Border.all(
                                  color: Colors.white,
                                  width: 2.w,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(
                                      0xFF006970,
                                    ).withOpacity(0.4),
                                    blurRadius: 8,
                                    spreadRadius: 3,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // 2. Package Pickup Location Marker
                          Marker(
                            point: packageLocation,
                            width: 65.w,
                            height: 55.h,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Icon container - Brown package icon
                                Container(
                                  width: 32.w,
                                  height: 32.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(4.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 3,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.inventory_2,
                                    color: const Color(
                                      0xFF8B4513,
                                    ), // Brown color
                                    size: 18.sp,
                                  ),
                                ),
                                SizedBox(height: 3.h),
                                // Red label
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 3.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFDC143C), // Red
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                  child: Text(
                                    'Pick Up',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9.sp,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // 3. Destination Marker (Drop Off)
                          Marker(
                            point: destinationLocation,
                            width: 75.w,
                            height: 55.h,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Icon container - Home icon
                                Container(
                                  width: 32.w,
                                  height: 32.w,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(4.r),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.2),
                                        blurRadius: 3,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Icon(
                                    Icons.home,
                                    color: const Color(0xFF2E7D32), // Green
                                    size: 18.sp,
                                  ),
                                ),
                                SizedBox(height: 3.h),
                                // Green label
                                Container(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 6.w,
                                    vertical: 3.h,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF2E7D32), // Green
                                    borderRadius: BorderRadius.circular(2.r),
                                  ),
                                  child: Text(
                                    'Drop Off',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 9.sp,
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),

                  // Back Button - Circular
                  Positioned(
                    left: 16.w,
                    top: 50.h,
                    child: GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: 40.w,
                        height: 40.w,
                        decoration: BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.15),
                              blurRadius: 8,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.arrow_back,
                          color: const Color(0xFF006970),
                          size: 22.sp,
                        ),
                      ),
                    ),
                  ),

                  // Zoom Controls
                  Positioned(
                    right: 16.w,
                    bottom: 280.h,
                    child: Column(
                      children: [
                        // Zoom In Button
                        GestureDetector(
                          onTap: () {
                            final currentZoom = mapController.camera.zoom;
                            mapController.move(
                              mapController.camera.center,
                              currentZoom + 1,
                            );
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                topLeft: Radius.circular(8.r),
                                topRight: Radius.circular(8.r),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.add,
                              color: const Color(0xFF006970),
                              size: 22.sp,
                            ),
                          ),
                        ),
                        Container(
                          width: 40.w,
                          height: 1.h,
                          color: Colors.grey[300],
                        ),
                        // Zoom Out Button
                        GestureDetector(
                          onTap: () {
                            final currentZoom = mapController.camera.zoom;
                            mapController.move(
                              mapController.camera.center,
                              currentZoom - 1,
                            );
                          },
                          child: Container(
                            width: 40.w,
                            height: 40.w,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.only(
                                bottomLeft: Radius.circular(8.r),
                                bottomRight: Radius.circular(8.r),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Icon(
                              Icons.remove,
                              color: const Color(0xFF006970),
                              size: 22.sp,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Bottom Sheet
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 240.h,
                      margin: EdgeInsets.symmetric(horizontal: 16.w),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20.r),
                          topRight: Radius.circular(20.r),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.15),
                            blurRadius: 15,
                            offset: const Offset(0, -2),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20.w,
                          vertical: 16.h,
                        ),
                        child: Column(
                          children: [
                            // Drag Handle
                            Container(
                              width: 40.w,
                              height: 4.h,
                              decoration: BoxDecoration(
                                color: Colors.grey[300],
                                borderRadius: BorderRadius.circular(2.r),
                              ),
                            ),
                            SizedBox(height: 16.h),

                            // Driver Info Section
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // Driver Avatar with initials
                                Container(
                                  width: 52.w,
                                  height: 52.w,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFB2DFDB),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Text(
                                      'DE',
                                      style: TextStyle(
                                        fontSize: 22.sp,
                                        fontFamily: 'Avenir',
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF4F4F4F),
                                      ),
                                    ),
                                  ),
                                ),

                                SizedBox(width: 12.w),

                                // Driver Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Davidson Edgar',
                                        style: TextStyle(
                                          fontSize: 16.sp,
                                          fontFamily: 'Avenir',
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF111111),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      Text(
                                        '20 Deliveries',
                                        style: TextStyle(
                                          fontSize: 12.sp,
                                          fontFamily: 'Avenir',
                                          fontWeight: FontWeight.w500,
                                          color: const Color(0xFF4F4F4F),
                                        ),
                                      ),
                                      SizedBox(height: 4.h),
                                      // Rating
                                      Row(
                                        children: [
                                          ...List.generate(
                                            4,
                                            (index) => Icon(
                                              Icons.star,
                                              size: 14.sp,
                                              color: const Color(0xFFFFC107),
                                            ),
                                          ),
                                          Icon(
                                            Icons.star_border,
                                            size: 14.sp,
                                            color: const Color(0xFFFFC107),
                                          ),
                                          SizedBox(width: 4.w),
                                          Text(
                                            '4.1',
                                            style: TextStyle(
                                              fontSize: 12.sp,
                                              fontFamily: 'Avenir',
                                              fontWeight: FontWeight.w500,
                                              color: const Color(0xFF4F4F4F),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),

                            SizedBox(height: 16.h),

                            // Package Type
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Text(
                                'Electronics/Gadgets',
                                style: TextStyle(
                                  fontSize: 14.sp,
                                  fontFamily: 'Avenir',
                                  fontWeight: FontWeight.w400,
                                  color: const Color(0xFF00122E),
                                ),
                              ),
                            ),

                            SizedBox(height: 6.h),

                            // Recipient Info
                            Align(
                              alignment: Alignment.centerLeft,
                              child: RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontSize: 10.sp,
                                    fontFamily: 'Avenir',
                                    fontWeight: FontWeight.w400,
                                    color: const Color(0xFF545454),
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: 'Receipient: Paul Pogba       ',
                                    ),
                                    TextSpan(
                                      text: '+41686869641',
                                      style: TextStyle(
                                        color: const Color(0xFF0945DE),
                                        fontSize: 10.sp,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const Spacer(),

                            // Start Delivery Button
                            SizedBox(
                              width: double.infinity,
                              height: 48.h,
                              child: ElevatedButton(
                                onPressed: () {
                                  // Handle start delivery
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF006970),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8.r),
                                  ),
                                  elevation: 0,
                                ),
                                child: Text(
                                  'Start Delivery',
                                  style: TextStyle(
                                    fontSize: 14.08.sp,
                                    fontFamily: 'Avenir',
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
    );
  }
}
