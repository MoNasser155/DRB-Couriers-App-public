// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'earnings_stats_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EarningsStatsModel _$EarningsStatsModelFromJson(Map<String, dynamic> json) {
  return _EarningsStatsModel.fromJson(json);
}

/// @nodoc
mixin _$EarningsStatsModel {
  /// total minutes worked in the period
  int get totalMinutes => throw _privateConstructorUsedError;

  /// human readable time like "42 Hours 32 Minutes"
  String get readableTime => throw _privateConstructorUsedError;

  /// Serializes this EarningsStatsModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EarningsStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EarningsStatsModelCopyWith<EarningsStatsModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EarningsStatsModelCopyWith<$Res> {
  factory $EarningsStatsModelCopyWith(
    EarningsStatsModel value,
    $Res Function(EarningsStatsModel) then,
  ) = _$EarningsStatsModelCopyWithImpl<$Res, EarningsStatsModel>;
  @useResult
  $Res call({int totalMinutes, String readableTime});
}

/// @nodoc
class _$EarningsStatsModelCopyWithImpl<$Res, $Val extends EarningsStatsModel>
    implements $EarningsStatsModelCopyWith<$Res> {
  _$EarningsStatsModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EarningsStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? totalMinutes = null, Object? readableTime = null}) {
    return _then(
      _value.copyWith(
            totalMinutes:
                null == totalMinutes
                    ? _value.totalMinutes
                    : totalMinutes // ignore: cast_nullable_to_non_nullable
                        as int,
            readableTime:
                null == readableTime
                    ? _value.readableTime
                    : readableTime // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EarningsStatsModelImplCopyWith<$Res>
    implements $EarningsStatsModelCopyWith<$Res> {
  factory _$$EarningsStatsModelImplCopyWith(
    _$EarningsStatsModelImpl value,
    $Res Function(_$EarningsStatsModelImpl) then,
  ) = __$$EarningsStatsModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int totalMinutes, String readableTime});
}

/// @nodoc
class __$$EarningsStatsModelImplCopyWithImpl<$Res>
    extends _$EarningsStatsModelCopyWithImpl<$Res, _$EarningsStatsModelImpl>
    implements _$$EarningsStatsModelImplCopyWith<$Res> {
  __$$EarningsStatsModelImplCopyWithImpl(
    _$EarningsStatsModelImpl _value,
    $Res Function(_$EarningsStatsModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EarningsStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? totalMinutes = null, Object? readableTime = null}) {
    return _then(
      _$EarningsStatsModelImpl(
        totalMinutes:
            null == totalMinutes
                ? _value.totalMinutes
                : totalMinutes // ignore: cast_nullable_to_non_nullable
                    as int,
        readableTime:
            null == readableTime
                ? _value.readableTime
                : readableTime // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EarningsStatsModelImpl implements _EarningsStatsModel {
  const _$EarningsStatsModelImpl({
    required this.totalMinutes,
    required this.readableTime,
  });

  factory _$EarningsStatsModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EarningsStatsModelImplFromJson(json);

  /// total minutes worked in the period
  @override
  final int totalMinutes;

  /// human readable time like "42 Hours 32 Minutes"
  @override
  final String readableTime;

  @override
  String toString() {
    return 'EarningsStatsModel(totalMinutes: $totalMinutes, readableTime: $readableTime)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EarningsStatsModelImpl &&
            (identical(other.totalMinutes, totalMinutes) ||
                other.totalMinutes == totalMinutes) &&
            (identical(other.readableTime, readableTime) ||
                other.readableTime == readableTime));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, totalMinutes, readableTime);

  /// Create a copy of EarningsStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EarningsStatsModelImplCopyWith<_$EarningsStatsModelImpl> get copyWith =>
      __$$EarningsStatsModelImplCopyWithImpl<_$EarningsStatsModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EarningsStatsModelImplToJson(this);
  }
}

abstract class _EarningsStatsModel implements EarningsStatsModel {
  const factory _EarningsStatsModel({
    required final int totalMinutes,
    required final String readableTime,
  }) = _$EarningsStatsModelImpl;

  factory _EarningsStatsModel.fromJson(Map<String, dynamic> json) =
      _$EarningsStatsModelImpl.fromJson;

  /// total minutes worked in the period
  @override
  int get totalMinutes;

  /// human readable time like "42 Hours 32 Minutes"
  @override
  String get readableTime;

  /// Create a copy of EarningsStatsModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EarningsStatsModelImplCopyWith<_$EarningsStatsModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
