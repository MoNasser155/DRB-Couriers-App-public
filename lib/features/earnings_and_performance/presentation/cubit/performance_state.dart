import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/performance_content.dart';

part 'performance_state.freezed.dart';

@freezed
class PerformanceState with _$PerformanceState {
  const factory PerformanceState.initial() = _Initial;
  const factory PerformanceState.loading() = _Loading;
  const factory PerformanceState.loaded({
    required int totalDeliveries,
    required double totalEarnings,
    required double averageRating,
    @Default([]) List<ReviewData> reviews,
  }) = _Loaded;
  const factory PerformanceState.error({required String message}) = _Error;
}

