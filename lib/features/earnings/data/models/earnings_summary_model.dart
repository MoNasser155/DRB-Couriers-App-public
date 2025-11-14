import 'package:freezed_annotation/freezed_annotation.dart';

part 'earnings_summary_model.freezed.dart';
part 'earnings_summary_model.g.dart';

@freezed
class DailyEarnings with _$DailyEarnings {
  const factory DailyEarnings({
    required DateTime date,
    required double amount,
    required int deliveries,
  }) = _DailyEarnings;

  factory DailyEarnings.fromJson(Map<String, dynamic> json) =>
      _$DailyEarningsFromJson(json);
}

@freezed
class EarningsSummaryModel with _$EarningsSummaryModel {
  const factory EarningsSummaryModel({
    required double currentBalance,
    required String currency,
    required String asAtDate,
    required DateTime startDate,
    required DateTime endDate,
    required DateTime nextPayoutDate,
    required int totalMinutes,
    required int deliveries,
    @Default([]) List<DailyEarnings> dailyEarnings,
  }) = _EarningsSummaryModel;

  factory EarningsSummaryModel.fromJson(Map<String, dynamic> json) =>
      _$EarningsSummaryModelFromJson(json);
}
