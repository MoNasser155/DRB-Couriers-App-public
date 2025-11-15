import 'package:freezed_annotation/freezed_annotation.dart';

part 'earnings_stats_model.freezed.dart';
part 'earnings_stats_model.g.dart';

@freezed
class EarningsStatsModel with _$EarningsStatsModel {
  const factory EarningsStatsModel({
    required int totalMinutes,
    required String readableTime,
  }) = _EarningsStatsModel;

  factory EarningsStatsModel.fromJson(Map<String, dynamic> json) =>
      _$EarningsStatsModelFromJson(json);
}
