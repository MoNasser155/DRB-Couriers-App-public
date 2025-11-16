// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earnings_stats_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EarningsStatsModelImpl _$$EarningsStatsModelImplFromJson(
  Map<String, dynamic> json,
) => _$EarningsStatsModelImpl(
  totalMinutes: (json['totalMinutes'] as num).toInt(),
  readableTime: json['readableTime'] as String,
);

Map<String, dynamic> _$$EarningsStatsModelImplToJson(
  _$EarningsStatsModelImpl instance,
) => <String, dynamic>{
  'totalMinutes': instance.totalMinutes,
  'readableTime': instance.readableTime,
};
