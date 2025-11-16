import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/earnings_summary_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/earnings_stats_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/payout_model.dart';

part 'earnings_state.freezed.dart';

@freezed
class EarningsState with _$EarningsState {
  const factory EarningsState.initial() = _Initial;
  const factory EarningsState.loading() = _Loading;
  const factory EarningsState.loaded({
    required EarningsSummaryModel summary,
    EarningsStatsModel? stats,
    PayoutModel? payout,
  }) = _Loaded;
  const factory EarningsState.error({required String message}) = _Error;
}
