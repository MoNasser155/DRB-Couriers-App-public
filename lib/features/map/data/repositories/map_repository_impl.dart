import 'package:dio/dio.dart';
import 'package:latlong2/latlong.dart';
import '../models/delivery_route_model.dart';

abstract class MapRepository {
  Future<List<LatLng>> fetchRoute({
    required LatLng start,
    required LatLng middle,
    required LatLng end,
  });

  Future<DeliveryRouteModel> getDeliveryRoute(String deliveryId);
}

class MapRepositoryImpl implements MapRepository {
  final Dio _dio;

  MapRepositoryImpl({Dio? dio}) : _dio = dio ?? Dio();

  @override
  Future<List<LatLng>> fetchRoute({
    required LatLng start,
    required LatLng middle,
    required LatLng end,
  }) async {
    try {
      // OSRM API endpoint
      final url =
          'https://router.project-osrm.org/route/v1/driving/${start.longitude},${start.latitude};${middle.longitude},${middle.latitude};${end.longitude},${end.latitude}?overview=full&geometries=geojson';

      final response = await _dio.get(url);

      if (response.statusCode == 200) {
        final data = response.data;
        final coordinates =
            data['routes'][0]['geometry']['coordinates'] as List;

        return coordinates
            .map((coord) => LatLng(coord[1] as double, coord[0] as double))
            .toList();
      } else {
        // Fallback to simple route
        return [start, middle, end];
      }
    } catch (e) {
      // Fallback to simple route on error
      return [start, middle, end];
    }
  }

  @override
  Future<DeliveryRouteModel> getDeliveryRoute(String deliveryId) async {
    // TODO: Replace with actual API call
    // Mock data for now
    final pickupLocation = LatLng(31.0364, 31.3777);
    final dropoffLocation = LatLng(31.0420, 31.3820);
    final destinationLocation = LatLng(31.0490, 31.3900);

    final routePoints = await fetchRoute(
      start: pickupLocation,
      middle: dropoffLocation,
      end: destinationLocation,
    );

    return DeliveryRouteModel(
      deliveryId: deliveryId,
      pickupLocation: pickupLocation,
      dropoffLocation: dropoffLocation,
      destinationLocation: destinationLocation,
      routePoints: routePoints,
      packageType: 'Electronics/Gadgets',
      recipientName: 'Paul Pogba',
      recipientPhone: '+41686869641',
      driverName: 'Davidson Edgar',
      driverInitials: 'DE',
      totalDeliveries: 20,
      rating: 4.1,
    );
  }
}
