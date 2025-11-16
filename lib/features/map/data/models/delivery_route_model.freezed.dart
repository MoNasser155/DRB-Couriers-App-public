// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'delivery_route_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DeliveryRouteModel _$DeliveryRouteModelFromJson(Map<String, dynamic> json) {
  return _DeliveryRouteModel.fromJson(json);
}

/// @nodoc
mixin _$DeliveryRouteModel {
  String get deliveryId => throw _privateConstructorUsedError;
  LatLng get pickupLocation => throw _privateConstructorUsedError;
  LatLng get dropoffLocation => throw _privateConstructorUsedError;
  LatLng get destinationLocation => throw _privateConstructorUsedError;
  List<LatLng> get routePoints => throw _privateConstructorUsedError;
  String? get packageType => throw _privateConstructorUsedError;
  String? get recipientName => throw _privateConstructorUsedError;
  String? get recipientPhone => throw _privateConstructorUsedError;
  String? get driverName => throw _privateConstructorUsedError;
  String? get driverInitials => throw _privateConstructorUsedError;
  int? get totalDeliveries => throw _privateConstructorUsedError;
  double? get rating => throw _privateConstructorUsedError;

  /// Serializes this DeliveryRouteModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DeliveryRouteModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DeliveryRouteModelCopyWith<DeliveryRouteModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DeliveryRouteModelCopyWith<$Res> {
  factory $DeliveryRouteModelCopyWith(
    DeliveryRouteModel value,
    $Res Function(DeliveryRouteModel) then,
  ) = _$DeliveryRouteModelCopyWithImpl<$Res, DeliveryRouteModel>;
  @useResult
  $Res call({
    String deliveryId,
    LatLng pickupLocation,
    LatLng dropoffLocation,
    LatLng destinationLocation,
    List<LatLng> routePoints,
    String? packageType,
    String? recipientName,
    String? recipientPhone,
    String? driverName,
    String? driverInitials,
    int? totalDeliveries,
    double? rating,
  });
}

/// @nodoc
class _$DeliveryRouteModelCopyWithImpl<$Res, $Val extends DeliveryRouteModel>
    implements $DeliveryRouteModelCopyWith<$Res> {
  _$DeliveryRouteModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DeliveryRouteModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deliveryId = null,
    Object? pickupLocation = null,
    Object? dropoffLocation = null,
    Object? destinationLocation = null,
    Object? routePoints = null,
    Object? packageType = freezed,
    Object? recipientName = freezed,
    Object? recipientPhone = freezed,
    Object? driverName = freezed,
    Object? driverInitials = freezed,
    Object? totalDeliveries = freezed,
    Object? rating = freezed,
  }) {
    return _then(
      _value.copyWith(
            deliveryId:
                null == deliveryId
                    ? _value.deliveryId
                    : deliveryId // ignore: cast_nullable_to_non_nullable
                        as String,
            pickupLocation:
                null == pickupLocation
                    ? _value.pickupLocation
                    : pickupLocation // ignore: cast_nullable_to_non_nullable
                        as LatLng,
            dropoffLocation:
                null == dropoffLocation
                    ? _value.dropoffLocation
                    : dropoffLocation // ignore: cast_nullable_to_non_nullable
                        as LatLng,
            destinationLocation:
                null == destinationLocation
                    ? _value.destinationLocation
                    : destinationLocation // ignore: cast_nullable_to_non_nullable
                        as LatLng,
            routePoints:
                null == routePoints
                    ? _value.routePoints
                    : routePoints // ignore: cast_nullable_to_non_nullable
                        as List<LatLng>,
            packageType:
                freezed == packageType
                    ? _value.packageType
                    : packageType // ignore: cast_nullable_to_non_nullable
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
            driverName:
                freezed == driverName
                    ? _value.driverName
                    : driverName // ignore: cast_nullable_to_non_nullable
                        as String?,
            driverInitials:
                freezed == driverInitials
                    ? _value.driverInitials
                    : driverInitials // ignore: cast_nullable_to_non_nullable
                        as String?,
            totalDeliveries:
                freezed == totalDeliveries
                    ? _value.totalDeliveries
                    : totalDeliveries // ignore: cast_nullable_to_non_nullable
                        as int?,
            rating:
                freezed == rating
                    ? _value.rating
                    : rating // ignore: cast_nullable_to_non_nullable
                        as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DeliveryRouteModelImplCopyWith<$Res>
    implements $DeliveryRouteModelCopyWith<$Res> {
  factory _$$DeliveryRouteModelImplCopyWith(
    _$DeliveryRouteModelImpl value,
    $Res Function(_$DeliveryRouteModelImpl) then,
  ) = __$$DeliveryRouteModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String deliveryId,
    LatLng pickupLocation,
    LatLng dropoffLocation,
    LatLng destinationLocation,
    List<LatLng> routePoints,
    String? packageType,
    String? recipientName,
    String? recipientPhone,
    String? driverName,
    String? driverInitials,
    int? totalDeliveries,
    double? rating,
  });
}

/// @nodoc
class __$$DeliveryRouteModelImplCopyWithImpl<$Res>
    extends _$DeliveryRouteModelCopyWithImpl<$Res, _$DeliveryRouteModelImpl>
    implements _$$DeliveryRouteModelImplCopyWith<$Res> {
  __$$DeliveryRouteModelImplCopyWithImpl(
    _$DeliveryRouteModelImpl _value,
    $Res Function(_$DeliveryRouteModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DeliveryRouteModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? deliveryId = null,
    Object? pickupLocation = null,
    Object? dropoffLocation = null,
    Object? destinationLocation = null,
    Object? routePoints = null,
    Object? packageType = freezed,
    Object? recipientName = freezed,
    Object? recipientPhone = freezed,
    Object? driverName = freezed,
    Object? driverInitials = freezed,
    Object? totalDeliveries = freezed,
    Object? rating = freezed,
  }) {
    return _then(
      _$DeliveryRouteModelImpl(
        deliveryId:
            null == deliveryId
                ? _value.deliveryId
                : deliveryId // ignore: cast_nullable_to_non_nullable
                    as String,
        pickupLocation:
            null == pickupLocation
                ? _value.pickupLocation
                : pickupLocation // ignore: cast_nullable_to_non_nullable
                    as LatLng,
        dropoffLocation:
            null == dropoffLocation
                ? _value.dropoffLocation
                : dropoffLocation // ignore: cast_nullable_to_non_nullable
                    as LatLng,
        destinationLocation:
            null == destinationLocation
                ? _value.destinationLocation
                : destinationLocation // ignore: cast_nullable_to_non_nullable
                    as LatLng,
        routePoints:
            null == routePoints
                ? _value._routePoints
                : routePoints // ignore: cast_nullable_to_non_nullable
                    as List<LatLng>,
        packageType:
            freezed == packageType
                ? _value.packageType
                : packageType // ignore: cast_nullable_to_non_nullable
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
        driverName:
            freezed == driverName
                ? _value.driverName
                : driverName // ignore: cast_nullable_to_non_nullable
                    as String?,
        driverInitials:
            freezed == driverInitials
                ? _value.driverInitials
                : driverInitials // ignore: cast_nullable_to_non_nullable
                    as String?,
        totalDeliveries:
            freezed == totalDeliveries
                ? _value.totalDeliveries
                : totalDeliveries // ignore: cast_nullable_to_non_nullable
                    as int?,
        rating:
            freezed == rating
                ? _value.rating
                : rating // ignore: cast_nullable_to_non_nullable
                    as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DeliveryRouteModelImpl implements _DeliveryRouteModel {
  const _$DeliveryRouteModelImpl({
    required this.deliveryId,
    required this.pickupLocation,
    required this.dropoffLocation,
    required this.destinationLocation,
    required final List<LatLng> routePoints,
    this.packageType,
    this.recipientName,
    this.recipientPhone,
    this.driverName,
    this.driverInitials,
    this.totalDeliveries,
    this.rating,
  }) : _routePoints = routePoints;

  factory _$DeliveryRouteModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$DeliveryRouteModelImplFromJson(json);

  @override
  final String deliveryId;
  @override
  final LatLng pickupLocation;
  @override
  final LatLng dropoffLocation;
  @override
  final LatLng destinationLocation;
  final List<LatLng> _routePoints;
  @override
  List<LatLng> get routePoints {
    if (_routePoints is EqualUnmodifiableListView) return _routePoints;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_routePoints);
  }

  @override
  final String? packageType;
  @override
  final String? recipientName;
  @override
  final String? recipientPhone;
  @override
  final String? driverName;
  @override
  final String? driverInitials;
  @override
  final int? totalDeliveries;
  @override
  final double? rating;

  @override
  String toString() {
    return 'DeliveryRouteModel(deliveryId: $deliveryId, pickupLocation: $pickupLocation, dropoffLocation: $dropoffLocation, destinationLocation: $destinationLocation, routePoints: $routePoints, packageType: $packageType, recipientName: $recipientName, recipientPhone: $recipientPhone, driverName: $driverName, driverInitials: $driverInitials, totalDeliveries: $totalDeliveries, rating: $rating)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DeliveryRouteModelImpl &&
            (identical(other.deliveryId, deliveryId) ||
                other.deliveryId == deliveryId) &&
            (identical(other.pickupLocation, pickupLocation) ||
                other.pickupLocation == pickupLocation) &&
            (identical(other.dropoffLocation, dropoffLocation) ||
                other.dropoffLocation == dropoffLocation) &&
            (identical(other.destinationLocation, destinationLocation) ||
                other.destinationLocation == destinationLocation) &&
            const DeepCollectionEquality().equals(
              other._routePoints,
              _routePoints,
            ) &&
            (identical(other.packageType, packageType) ||
                other.packageType == packageType) &&
            (identical(other.recipientName, recipientName) ||
                other.recipientName == recipientName) &&
            (identical(other.recipientPhone, recipientPhone) ||
                other.recipientPhone == recipientPhone) &&
            (identical(other.driverName, driverName) ||
                other.driverName == driverName) &&
            (identical(other.driverInitials, driverInitials) ||
                other.driverInitials == driverInitials) &&
            (identical(other.totalDeliveries, totalDeliveries) ||
                other.totalDeliveries == totalDeliveries) &&
            (identical(other.rating, rating) || other.rating == rating));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    deliveryId,
    pickupLocation,
    dropoffLocation,
    destinationLocation,
    const DeepCollectionEquality().hash(_routePoints),
    packageType,
    recipientName,
    recipientPhone,
    driverName,
    driverInitials,
    totalDeliveries,
    rating,
  );

  /// Create a copy of DeliveryRouteModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DeliveryRouteModelImplCopyWith<_$DeliveryRouteModelImpl> get copyWith =>
      __$$DeliveryRouteModelImplCopyWithImpl<_$DeliveryRouteModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DeliveryRouteModelImplToJson(this);
  }
}

abstract class _DeliveryRouteModel implements DeliveryRouteModel {
  const factory _DeliveryRouteModel({
    required final String deliveryId,
    required final LatLng pickupLocation,
    required final LatLng dropoffLocation,
    required final LatLng destinationLocation,
    required final List<LatLng> routePoints,
    final String? packageType,
    final String? recipientName,
    final String? recipientPhone,
    final String? driverName,
    final String? driverInitials,
    final int? totalDeliveries,
    final double? rating,
  }) = _$DeliveryRouteModelImpl;

  factory _DeliveryRouteModel.fromJson(Map<String, dynamic> json) =
      _$DeliveryRouteModelImpl.fromJson;

  @override
  String get deliveryId;
  @override
  LatLng get pickupLocation;
  @override
  LatLng get dropoffLocation;
  @override
  LatLng get destinationLocation;
  @override
  List<LatLng> get routePoints;
  @override
  String? get packageType;
  @override
  String? get recipientName;
  @override
  String? get recipientPhone;
  @override
  String? get driverName;
  @override
  String? get driverInitials;
  @override
  int? get totalDeliveries;
  @override
  double? get rating;

  /// Create a copy of DeliveryRouteModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DeliveryRouteModelImplCopyWith<_$DeliveryRouteModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
