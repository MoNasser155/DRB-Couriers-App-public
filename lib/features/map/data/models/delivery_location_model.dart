import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:latlong2/latlong.dart';

part 'delivery_location_model.freezed.dart';
part 'delivery_location_model.g.dart';

@freezed
class DeliveryLocationModel with _$DeliveryLocationModel {
  const factory DeliveryLocationModel({
    required String id,
    required MarkType type,
    required double latitude,
    required double longitude,
    String? address,
    String? recipientName,
    String? recipientPhone,
  }) = _DeliveryLocationModel;

  factory DeliveryLocationModel.fromJson(Map<String, dynamic> json) =>
      _$DeliveryLocationModelFromJson(json);
}

extension DeliveryLocationModelX on DeliveryLocationModel {
  LatLng get coordinates => LatLng(latitude, longitude);
}

enum MarkType { pickup, dropoff, destination }
