// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delivery_location_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DeliveryLocationModelImpl _$$DeliveryLocationModelImplFromJson(
  Map<String, dynamic> json,
) => _$DeliveryLocationModelImpl(
  id: json['id'] as String,
  type: $enumDecode(_$MarkTypeEnumMap, json['type']),
  latitude: (json['latitude'] as num).toDouble(),
  longitude: (json['longitude'] as num).toDouble(),
  address: json['address'] as String?,
  recipientName: json['recipientName'] as String?,
  recipientPhone: json['recipientPhone'] as String?,
);

Map<String, dynamic> _$$DeliveryLocationModelImplToJson(
  _$DeliveryLocationModelImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'type': _$MarkTypeEnumMap[instance.type]!,
  'latitude': instance.latitude,
  'longitude': instance.longitude,
  'address': instance.address,
  'recipientName': instance.recipientName,
  'recipientPhone': instance.recipientPhone,
};

const _$MarkTypeEnumMap = {
  MarkType.pickup: 'pickup',
  MarkType.dropoff: 'dropoff',
  MarkType.destination: 'destination',
};
