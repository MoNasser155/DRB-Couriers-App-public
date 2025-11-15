// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings_summary_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DailyEarningsImpl _$$DailyEarningsImplFromJson(Map<String, dynamic> json) =>
    _$DailyEarningsImpl(
      date: DateTime.parse(json['date'] as String),
      amount: (json['amount'] as num).toDouble(),
      deliveries: (json['deliveries'] as num).toInt(),
    );

Map<String, dynamic> _$$DailyEarningsImplToJson(_$DailyEarningsImpl instance) =>
    <String, dynamic>{
      'date': instance.date.toIso8601String(),
      'amount': instance.amount,
      'deliveries': instance.deliveries,
    };

_$EarningsSummaryModelImpl _$$EarningsSummaryModelImplFromJson(
  Map<String, dynamic> json,
) => _$EarningsSummaryModelImpl(
  currentBalance: (json['currentBalance'] as num).toDouble(),
  currency: json['currency'] as String,
  asAtDate: json['asAtDate'] as String,
  startDate: DateTime.parse(json['startDate'] as String),
  endDate: DateTime.parse(json['endDate'] as String),
  nextPayoutDate: DateTime.parse(json['nextPayoutDate'] as String),
  totalMinutes: (json['totalMinutes'] as num).toInt(),
  deliveries: (json['deliveries'] as num).toInt(),
  dailyEarnings:
      (json['dailyEarnings'] as List<dynamic>?)
          ?.map((e) => DailyEarnings.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$EarningsSummaryModelImplToJson(
  _$EarningsSummaryModelImpl instance,
) => <String, dynamic>{
  'currentBalance': instance.currentBalance,
  'currency': instance.currency,
  'asAtDate': instance.asAtDate,
  'startDate': instance.startDate.toIso8601String(),
  'endDate': instance.endDate.toIso8601String(),
  'nextPayoutDate': instance.nextPayoutDate.toIso8601String(),
  'totalMinutes': instance.totalMinutes,
  'deliveries': instance.deliveries,
  'dailyEarnings': instance.dailyEarnings,
};
