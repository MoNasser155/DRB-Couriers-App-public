import 'package:courier_app/features/map/data/models/delivery_route_model.dart';
import 'package:latlong2/latlong.dart';

abstract class MapRepository {
  Future<List<LatLng>> fetchRoute({
    required LatLng start,
    required LatLng middle,
    required LatLng end,
  });

  Future<DeliveryRouteModel> getDeliveryRoute(String deliveryId);
}
