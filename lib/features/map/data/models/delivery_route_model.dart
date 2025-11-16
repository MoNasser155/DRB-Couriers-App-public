import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'delivery_route_model.freezed.dart';
part 'delivery_route_model.g.dart';

@freezed
class DeliveryRouteModel with _$DeliveryRouteModel {
  const factory DeliveryRouteModel({
    required String deliveryId,
    required LatLng pickupLocation,
    required LatLng dropoffLocation,
    required LatLng destinationLocation,
    required List<LatLng> routePoints,
    String? packageType,
    String? recipientName,
    String? recipientPhone,
    String? driverName,
    String? driverInitials,
    int? totalDeliveries,
    double? rating,
  }) = _DeliveryRouteModel;

  factory DeliveryRouteModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryRouteModelFromJson(json);
}
