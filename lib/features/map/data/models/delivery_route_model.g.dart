// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_route_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeliveryRouteModelImpl _$$DeliveryRouteModelImplFromJson(
  Map<String, dynamic> json,
) => _$DeliveryRouteModelImpl(
  deliveryId: json['deliveryId'] as String,
  pickupLocation: LatLng.fromJson(
    json['pickupLocation'] as Map<String, dynamic>,
  ),
  dropoffLocation: LatLng.fromJson(
    json['dropoffLocation'] as Map<String, dynamic>,
  ),
  destinationLocation: LatLng.fromJson(
    json['destinationLocation'] as Map<String, dynamic>,
  ),
  routePoints:
      (json['routePoints'] as List<dynamic>)
          .map((e) => LatLng.fromJson(e as Map<String, dynamic>))
          .toList(),
  packageType: json['packageType'] as String?,
  recipientName: json['recipientName'] as String?,
  recipientPhone: json['recipientPhone'] as String?,
  driverName: json['driverName'] as String?,
  driverInitials: json['driverInitials'] as String?,
  totalDeliveries: (json['totalDeliveries'] as num?)?.toInt(),
  rating: (json['rating'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$DeliveryRouteModelImplToJson(
  _$DeliveryRouteModelImpl instance,
) => <String, dynamic>{
  'deliveryId': instance.deliveryId,
  'pickupLocation': instance.pickupLocation,
  'dropoffLocation': instance.dropoffLocation,
  'destinationLocation': instance.destinationLocation,
  'routePoints': instance.routePoints,
  'packageType': instance.packageType,
  'recipientName': instance.recipientName,
  'recipientPhone': instance.recipientPhone,
  'driverName': instance.driverName,
  'driverInitials': instance.driverInitials,
  'totalDeliveries': instance.totalDeliveries,
  'rating': instance.rating,
};
