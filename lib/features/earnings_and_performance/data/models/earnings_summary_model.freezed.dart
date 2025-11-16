// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'earnings_summary_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DailyEarnings _$DailyEarningsFromJson(Map<String, dynamic> json) {
  return _DailyEarnings.fromJson(json);
}

/// @nodoc
mixin _$DailyEarnings {
  DateTime get date => throw _privateConstructorUsedError;
  double get amount => throw _privateConstructorUsedError;
  int get deliveries => throw _privateConstructorUsedError;

  /// Serializes this DailyEarnings to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DailyEarnings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DailyEarningsCopyWith<DailyEarnings> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DailyEarningsCopyWith<$Res> {
  factory $DailyEarningsCopyWith(
    DailyEarnings value,
    $Res Function(DailyEarnings) then,
  ) = _$DailyEarningsCopyWithImpl<$Res, DailyEarnings>;
  @useResult
  $Res call({DateTime date, double amount, int deliveries});
}

/// @nodoc
class _$DailyEarningsCopyWithImpl<$Res, $Val extends DailyEarnings>
    implements $DailyEarningsCopyWith<$Res> {
  _$DailyEarningsCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DailyEarnings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? deliveries = null,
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
            deliveries:
                null == deliveries
                    ? _value.deliveries
                    : deliveries // ignore: cast_nullable_to_non_nullable
                        as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DailyEarningsImplCopyWith<$Res>
    implements $DailyEarningsCopyWith<$Res> {
  factory _$$DailyEarningsImplCopyWith(
    _$DailyEarningsImpl value,
    $Res Function(_$DailyEarningsImpl) then,
  ) = __$$DailyEarningsImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({DateTime date, double amount, int deliveries});
}

/// @nodoc
class __$$DailyEarningsImplCopyWithImpl<$Res>
    extends _$DailyEarningsCopyWithImpl<$Res, _$DailyEarningsImpl>
    implements _$$DailyEarningsImplCopyWith<$Res> {
  __$$DailyEarningsImplCopyWithImpl(
    _$DailyEarningsImpl _value,
    $Res Function(_$DailyEarningsImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DailyEarnings
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? date = null,
    Object? amount = null,
    Object? deliveries = null,
  }) {
    return _then(
      _$DailyEarningsImpl(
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
        deliveries:
            null == deliveries
                ? _value.deliveries
                : deliveries // ignore: cast_nullable_to_non_nullable
                    as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DailyEarningsImpl implements _DailyEarnings {
  const _$DailyEarningsImpl({
    required this.date,
    required this.amount,
    required this.deliveries,
  });

  factory _$DailyEarningsImpl.fromJson(Map<String, dynamic> json) =>
      _$$DailyEarningsImplFromJson(json);

  @override
  final DateTime date;
  @override
  final double amount;
  @override
  final int deliveries;

  @override
  String toString() {
    return 'DailyEarnings(date: $date, amount: $amount, deliveries: $deliveries)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DailyEarningsImpl &&
            (identical(other.date, date) || other.date == date) &&
            (identical(other.amount, amount) || other.amount == amount) &&
            (identical(other.deliveries, deliveries) ||
                other.deliveries == deliveries));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, date, amount, deliveries);

  /// Create a copy of DailyEarnings
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DailyEarningsImplCopyWith<_$DailyEarningsImpl> get copyWith =>
      __$$DailyEarningsImplCopyWithImpl<_$DailyEarningsImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DailyEarningsImplToJson(this);
  }
}

abstract class _DailyEarnings implements DailyEarnings {
  const factory _DailyEarnings({
    required final DateTime date,
    required final double amount,
    required final int deliveries,
  }) = _$DailyEarningsImpl;

  factory _DailyEarnings.fromJson(Map<String, dynamic> json) =
      _$DailyEarningsImpl.fromJson;

  @override
  DateTime get date;
  @override
  double get amount;
  @override
  int get deliveries;

  /// Create a copy of DailyEarnings
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DailyEarningsImplCopyWith<_$DailyEarningsImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

EarningsSummaryModel _$EarningsSummaryModelFromJson(Map<String, dynamic> json) {
  return _EarningsSummaryModel.fromJson(json);
}

/// @nodoc
mixin _$EarningsSummaryModel {
  double get currentBalance => throw _privateConstructorUsedError;
  String get currency => throw _privateConstructorUsedError;
  String get asAtDate => throw _privateConstructorUsedError;
  DateTime get startDate => throw _privateConstructorUsedError;
  DateTime get endDate => throw _privateConstructorUsedError;
  DateTime get nextPayoutDate => throw _privateConstructorUsedError;
  int get totalMinutes => throw _privateConstructorUsedError;
  int get deliveries => throw _privateConstructorUsedError;
  List<DailyEarnings> get dailyEarnings => throw _privateConstructorUsedError;

  /// Serializes this EarningsSummaryModel to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EarningsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EarningsSummaryModelCopyWith<EarningsSummaryModel> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EarningsSummaryModelCopyWith<$Res> {
  factory $EarningsSummaryModelCopyWith(
    EarningsSummaryModel value,
    $Res Function(EarningsSummaryModel) then,
  ) = _$EarningsSummaryModelCopyWithImpl<$Res, EarningsSummaryModel>;
  @useResult
  $Res call({
    double currentBalance,
    String currency,
    String asAtDate,
    DateTime startDate,
    DateTime endDate,
    DateTime nextPayoutDate,
    int totalMinutes,
    int deliveries,
    List<DailyEarnings> dailyEarnings,
  });
}

/// @nodoc
class _$EarningsSummaryModelCopyWithImpl<
  $Res,
  $Val extends EarningsSummaryModel
>
    implements $EarningsSummaryModelCopyWith<$Res> {
  _$EarningsSummaryModelCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EarningsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentBalance = null,
    Object? currency = null,
    Object? asAtDate = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? nextPayoutDate = null,
    Object? totalMinutes = null,
    Object? deliveries = null,
    Object? dailyEarnings = null,
  }) {
    return _then(
      _value.copyWith(
            currentBalance:
                null == currentBalance
                    ? _value.currentBalance
                    : currentBalance // ignore: cast_nullable_to_non_nullable
                        as double,
            currency:
                null == currency
                    ? _value.currency
                    : currency // ignore: cast_nullable_to_non_nullable
                        as String,
            asAtDate:
                null == asAtDate
                    ? _value.asAtDate
                    : asAtDate // ignore: cast_nullable_to_non_nullable
                        as String,
            startDate:
                null == startDate
                    ? _value.startDate
                    : startDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            endDate:
                null == endDate
                    ? _value.endDate
                    : endDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            nextPayoutDate:
                null == nextPayoutDate
                    ? _value.nextPayoutDate
                    : nextPayoutDate // ignore: cast_nullable_to_non_nullable
                        as DateTime,
            totalMinutes:
                null == totalMinutes
                    ? _value.totalMinutes
                    : totalMinutes // ignore: cast_nullable_to_non_nullable
                        as int,
            deliveries:
                null == deliveries
                    ? _value.deliveries
                    : deliveries // ignore: cast_nullable_to_non_nullable
                        as int,
            dailyEarnings:
                null == dailyEarnings
                    ? _value.dailyEarnings
                    : dailyEarnings // ignore: cast_nullable_to_non_nullable
                        as List<DailyEarnings>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EarningsSummaryModelImplCopyWith<$Res>
    implements $EarningsSummaryModelCopyWith<$Res> {
  factory _$$EarningsSummaryModelImplCopyWith(
    _$EarningsSummaryModelImpl value,
    $Res Function(_$EarningsSummaryModelImpl) then,
  ) = __$$EarningsSummaryModelImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    double currentBalance,
    String currency,
    String asAtDate,
    DateTime startDate,
    DateTime endDate,
    DateTime nextPayoutDate,
    int totalMinutes,
    int deliveries,
    List<DailyEarnings> dailyEarnings,
  });
}

/// @nodoc
class __$$EarningsSummaryModelImplCopyWithImpl<$Res>
    extends _$EarningsSummaryModelCopyWithImpl<$Res, _$EarningsSummaryModelImpl>
    implements _$$EarningsSummaryModelImplCopyWith<$Res> {
  __$$EarningsSummaryModelImplCopyWithImpl(
    _$EarningsSummaryModelImpl _value,
    $Res Function(_$EarningsSummaryModelImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EarningsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? currentBalance = null,
    Object? currency = null,
    Object? asAtDate = null,
    Object? startDate = null,
    Object? endDate = null,
    Object? nextPayoutDate = null,
    Object? totalMinutes = null,
    Object? deliveries = null,
    Object? dailyEarnings = null,
  }) {
    return _then(
      _$EarningsSummaryModelImpl(
        currentBalance:
            null == currentBalance
                ? _value.currentBalance
                : currentBalance // ignore: cast_nullable_to_non_nullable
                    as double,
        currency:
            null == currency
                ? _value.currency
                : currency // ignore: cast_nullable_to_non_nullable
                    as String,
        asAtDate:
            null == asAtDate
                ? _value.asAtDate
                : asAtDate // ignore: cast_nullable_to_non_nullable
                    as String,
        startDate:
            null == startDate
                ? _value.startDate
                : startDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        endDate:
            null == endDate
                ? _value.endDate
                : endDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        nextPayoutDate:
            null == nextPayoutDate
                ? _value.nextPayoutDate
                : nextPayoutDate // ignore: cast_nullable_to_non_nullable
                    as DateTime,
        totalMinutes:
            null == totalMinutes
                ? _value.totalMinutes
                : totalMinutes // ignore: cast_nullable_to_non_nullable
                    as int,
        deliveries:
            null == deliveries
                ? _value.deliveries
                : deliveries // ignore: cast_nullable_to_non_nullable
                    as int,
        dailyEarnings:
            null == dailyEarnings
                ? _value._dailyEarnings
                : dailyEarnings // ignore: cast_nullable_to_non_nullable
                    as List<DailyEarnings>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EarningsSummaryModelImpl implements _EarningsSummaryModel {
  const _$EarningsSummaryModelImpl({
    required this.currentBalance,
    required this.currency,
    required this.asAtDate,
    required this.startDate,
    required this.endDate,
    required this.nextPayoutDate,
    required this.totalMinutes,
    required this.deliveries,
    final List<DailyEarnings> dailyEarnings = const [],
  }) : _dailyEarnings = dailyEarnings;

  factory _$EarningsSummaryModelImpl.fromJson(Map<String, dynamic> json) =>
      _$$EarningsSummaryModelImplFromJson(json);

  @override
  final double currentBalance;
  @override
  final String currency;
  @override
  final String asAtDate;
  @override
  final DateTime startDate;
  @override
  final DateTime endDate;
  @override
  final DateTime nextPayoutDate;
  @override
  final int totalMinutes;
  @override
  final int deliveries;
  final List<DailyEarnings> _dailyEarnings;
  @override
  @JsonKey()
  List<DailyEarnings> get dailyEarnings {
    if (_dailyEarnings is EqualUnmodifiableListView) return _dailyEarnings;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_dailyEarnings);
  }

  @override
  String toString() {
    return 'EarningsSummaryModel(currentBalance: $currentBalance, currency: $currency, asAtDate: $asAtDate, startDate: $startDate, endDate: $endDate, nextPayoutDate: $nextPayoutDate, totalMinutes: $totalMinutes, deliveries: $deliveries, dailyEarnings: $dailyEarnings)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EarningsSummaryModelImpl &&
            (identical(other.currentBalance, currentBalance) ||
                other.currentBalance == currentBalance) &&
            (identical(other.currency, currency) ||
                other.currency == currency) &&
            (identical(other.asAtDate, asAtDate) ||
                other.asAtDate == asAtDate) &&
            (identical(other.startDate, startDate) ||
                other.startDate == startDate) &&
            (identical(other.endDate, endDate) || other.endDate == endDate) &&
            (identical(other.nextPayoutDate, nextPayoutDate) ||
                other.nextPayoutDate == nextPayoutDate) &&
            (identical(other.totalMinutes, totalMinutes) ||
                other.totalMinutes == totalMinutes) &&
            (identical(other.deliveries, deliveries) ||
                other.deliveries == deliveries) &&
            const DeepCollectionEquality().equals(
              other._dailyEarnings,
              _dailyEarnings,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    currentBalance,
    currency,
    asAtDate,
    startDate,
    endDate,
    nextPayoutDate,
    totalMinutes,
    deliveries,
    const DeepCollectionEquality().hash(_dailyEarnings),
  );

  /// Create a copy of EarningsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EarningsSummaryModelImplCopyWith<_$EarningsSummaryModelImpl>
  get copyWith =>
      __$$EarningsSummaryModelImplCopyWithImpl<_$EarningsSummaryModelImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EarningsSummaryModelImplToJson(this);
  }
}

abstract class _EarningsSummaryModel implements EarningsSummaryModel {
  const factory _EarningsSummaryModel({
    required final double currentBalance,
    required final String currency,
    required final String asAtDate,
    required final DateTime startDate,
    required final DateTime endDate,
    required final DateTime nextPayoutDate,
    required final int totalMinutes,
    required final int deliveries,
    final List<DailyEarnings> dailyEarnings,
  }) = _$EarningsSummaryModelImpl;

  factory _EarningsSummaryModel.fromJson(Map<String, dynamic> json) =
      _$EarningsSummaryModelImpl.fromJson;

  @override
  double get currentBalance;
  @override
  String get currency;
  @override
  String get asAtDate;
  @override
  DateTime get startDate;
  @override
  DateTime get endDate;
  @override
  DateTime get nextPayoutDate;
  @override
  int get totalMinutes;
  @override
  int get deliveries;
  @override
  List<DailyEarnings> get dailyEarnings;

  /// Create a copy of EarningsSummaryModel
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EarningsSummaryModelImplCopyWith<_$EarningsSummaryModelImpl>
  get copyWith => throw _privateConstructorUsedError;
}
