// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery_location_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DeliveryLocationModel _$DeliveryLocationModelFromJson(
  Map<String, dynamic> json,
) {
  return _DeliveryLocationModel.fromJson(json);
}

/// @nodoc
mixin _$DeliveryLocationModel {
  String get id => throw _privateConstructorUsedError;
  String get type =>
      throw _privateConstructorUsedError; // 'pickup', 'dropoff', 'destination'
  double get latitude => throw _privateConstructorUsedError;
  double get longitude => throw _privateConstructorUsedError;
  String? get address => throw _privateConstructorUsedError;
  String? get recipientName => throw _privateConstructorUsedError;
  String? get recipientPhone => throw _privateConstructorUsedError;

  /// Serializes this DeliveryLocationModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryLocationModelCopyWith<DeliveryLocationModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryLocationModelCopyWith<$Res> {
  factory $DeliveryLocationModelCopyWith(
    DeliveryLocationModel value,
    $Res Function(DeliveryLocationModel) then,
  ) = _$DeliveryLocationModelCopyWithImpl<$Res, DeliveryLocationModel>;
  @useResult
  $Res call({
    String id,
    String type,
    double latitude,
    double longitude,
    String? address,
    String? recipientName,
    String? recipientPhone,
  });
}

/// @nodoc
class _$DeliveryLocationModelCopyWithImpl<
  $Res,
  $Val extends DeliveryLocationModel
>
    implements $DeliveryLocationModelCopyWith<$Res> {
  _$DeliveryLocationModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? recipientName = freezed,
    Object? recipientPhone = freezed,
  }) {
    return _then(
      _value.copyWith(
            id:
                null == id
                    ? _value.id
                    : id // ignore: cast_nullable_to_non_nullable
                        as String,
            type:
                null == type
                    ? _value.type
                    : type // ignore: cast_nullable_to_non_nullable
                        as String,
            latitude:
                null == latitude
                    ? _value.latitude
                    : latitude // ignore: cast_nullable_to_non_nullable
                        as double,
            longitude:
                null == longitude
                    ? _value.longitude
                    : longitude // ignore: cast_nullable_to_non_nullable
                        as double,
            address:
                freezed == address
                    ? _value.address
                    : address // ignore: cast_nullable_to_non_nullable
                        as String?,
            recipientName:
                freezed == recipientName
                    ? _value.recipientName
                    : recipientName // ignore: cast_nullable_to_non_nullable
                        as String?,
            recipientPhone:
                freezed == recipientPhone
                    ? _value.recipientPhone
                    : recipientPhone // ignore: cast_nullable_to_non_nullable
                        as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeliveryLocationModelImplCopyWith<$Res>
    implements $DeliveryLocationModelCopyWith<$Res> {
  factory _$$DeliveryLocationModelImplCopyWith(
    _$DeliveryLocationModelImpl value,
    $Res Function(_$DeliveryLocationModelImpl) then,
  ) = __$$DeliveryLocationModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String id,
    String type,
    double latitude,
    double longitude,
    String? address,
    String? recipientName,
    String? recipientPhone,
  });
}

/// @nodoc
class __$$DeliveryLocationModelImplCopyWithImpl<$Res>
    extends
        _$DeliveryLocationModelCopyWithImpl<$Res, _$DeliveryLocationModelImpl>
    implements _$$DeliveryLocationModelImplCopyWith<$Res> {
  __$$DeliveryLocationModelImplCopyWithImpl(
    _$DeliveryLocationModelImpl _value,
    $Res Function(_$DeliveryLocationModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeliveryLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? type = null,
    Object? latitude = null,
    Object? longitude = null,
    Object? address = freezed,
    Object? recipientName = freezed,
    Object? recipientPhone = freezed,
  }) {
    return _then(
      _$DeliveryLocationModelImpl(
        id:
            null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                    as String,
        type:
            null == type
                ? _value.type
                : type // ignore: cast_nullable_to_non_nullable
                    as String,
        latitude:
            null == latitude
                ? _value.latitude
                : latitude // ignore: cast_nullable_to_non_nullable
                    as double,
        longitude:
            null == longitude
                ? _value.longitude
                : longitude // ignore: cast_nullable_to_non_nullable
                    as double,
        address:
            freezed == address
                ? _value.address
                : address // ignore: cast_nullable_to_non_nullable
                    as String?,
        recipientName:
            freezed == recipientName
                ? _value.recipientName
                : recipientName // ignore: cast_nullable_to_non_nullable
                    as String?,
        recipientPhone:
            freezed == recipientPhone
                ? _value.recipientPhone
                : recipientPhone // ignore: cast_nullable_to_non_nullable
                    as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryLocationModelImpl implements _DeliveryLocationModel {
  const _$DeliveryLocationModelImpl({
    required this.id,
    required this.type,
    required this.latitude,
    required this.longitude,
    this.address,
    this.recipientName,
    this.recipientPhone,
  });

  factory _$DeliveryLocationModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryLocationModelImplFromJson(json);

  @override
  final String id;
  @override
  final String type;
  // 'pickup', 'dropoff', 'destination'
  @override
  final double latitude;
  @override
  final double longitude;
  @override
  final String? address;
  @override
  final String? recipientName;
  @override
  final String? recipientPhone;

  @override
  String toString() {
    return 'DeliveryLocationModel(id: $id, type: $type, latitude: $latitude, longitude: $longitude, address: $address, recipientName: $recipientName, recipientPhone: $recipientPhone)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryLocationModelImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.type, type) || other.type == type) &&
            (identical(other.latitude, latitude) ||
                other.latitude == latitude) &&
            (identical(other.longitude, longitude) ||
                other.longitude == longitude) &&
            (identical(other.address, address) || other.address == address) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    type,
    latitude,
    longitude,
    address,
    recipientName,
    recipientPhone,
  );

  /// Create a copy of DeliveryLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryLocationModelImplCopyWith<_$DeliveryLocationModelImpl>
  get copyWith =>
      __$$DeliveryLocationModelImplCopyWithImpl<_$DeliveryLocationModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryLocationModelImplToJson(this);
  }
}

abstract class _DeliveryLocationModel implements DeliveryLocationModel {
  const factory _DeliveryLocationModel({
    required final String id,
    required final String type,
    required final double latitude,
    required final double longitude,
    final String? address,
    final String? recipientName,
    final String? recipientPhone,
  }) = _$DeliveryLocationModelImpl;

  factory _DeliveryLocationModel.fromJson(Map<String, dynamic> json) =
      _$DeliveryLocationModelImpl.fromJson;

  @override
  String get id;
  @override
  String get type; // 'pickup', 'dropoff', 'destination'
  @override
  double get latitude;
  @override
  double get longitude;
  @override
  String? get address;
  @override
  String? get recipientName;
  @override
  String? get recipientPhone;

  /// Create a copy of DeliveryLocationModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryLocationModelImplCopyWith<_$DeliveryLocationModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
