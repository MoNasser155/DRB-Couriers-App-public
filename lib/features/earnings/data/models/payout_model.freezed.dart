// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'payout_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PayoutModel _$PayoutModelFromJson(Map<String, dynamic> json) {
  return _PayoutModel.fromJson(json);
}

/// @nodoc
mixin _$PayoutModel {
  DateTime get date => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;

  /// Serializes this PayoutModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PayoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PayoutModelCopyWith<PayoutModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PayoutModelCopyWith<$Res> {
  factory $PayoutModelCopyWith(
    PayoutModel value,
    $Res Function(PayoutModel) then,
  ) = _$PayoutModelCopyWithImpl<$Res, PayoutModel>;
  @useResult
  $Res call({DateTime date, double amount, String currency});
}

/// @nodoc
class _$PayoutModelCopyWithImpl<$Res, $Val extends PayoutModel>
    implements $PayoutModelCopyWith<$Res> {
  _$PayoutModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PayoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _value.copyWith(
            date:
                null == date
                    ? _value.date
                    : date // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            amount:
                null == amount
                    ? _value.amount
                    : amount // ignore: cast_nullable_to_non_nullable
                        as double,
            currency:
                null == currency
                    ? _value.currency
                    : currency // ignore: cast_nullable_to_non_nullable
                        as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PayoutModelImplCopyWith<$Res>
    implements $PayoutModelCopyWith<$Res> {
  factory _$$PayoutModelImplCopyWith(
    _$PayoutModelImpl value,
    $Res Function(_$PayoutModelImpl) then,
  ) = __$$PayoutModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, double amount, String currency});
}

/// @nodoc
class __$$PayoutModelImplCopyWithImpl<$Res>
    extends _$PayoutModelCopyWithImpl<$Res, _$PayoutModelImpl>
    implements _$$PayoutModelImplCopyWith<$Res> {
  __$$PayoutModelImplCopyWithImpl(
    _$PayoutModelImpl _value,
    $Res Function(_$PayoutModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PayoutModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? currency = null,
  }) {
    return _then(
      _$PayoutModelImpl(
        date:
            null == date
                ? _value.date
                : date // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        amount:
            null == amount
                ? _value.amount
                : amount // ignore: cast_nullable_to_non_nullable
                    as double,
        currency:
            null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                    as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PayoutModelImpl implements _PayoutModel {
  const _$PayoutModelImpl({
    required this.date,
    required this.amount,
    required this.currency,
  });

  factory _$PayoutModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$PayoutModelImplFromJson(json);

  @override
  final DateTime date;
  @override
  final double amount;
  @override
  final String currency;

  @override
  String toString() {
    return 'PayoutModel(date: $date, amount: $amount, currency: $currency)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PayoutModelImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.currency, currency) ||
                other.currency == currency));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, amount, currency);

  /// Create a copy of PayoutModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PayoutModelImplCopyWith<_$PayoutModelImpl> get copyWith =>
      __$$PayoutModelImplCopyWithImpl<_$PayoutModelImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PayoutModelImplToJson(this);
  }
}

abstract class _PayoutModel implements PayoutModel {
  const factory _PayoutModel({
    required final DateTime date,
    required final double amount,
    required final String currency,
  }) = _$PayoutModelImpl;

  factory _PayoutModel.fromJson(Map<String, dynamic> json) =
      _$PayoutModelImpl.fromJson;

  @override
  DateTime get date;
  @override
  double get amount;
  @override
  String get currency;

  /// Create a copy of PayoutModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PayoutModelImplCopyWith<_$PayoutModelImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
