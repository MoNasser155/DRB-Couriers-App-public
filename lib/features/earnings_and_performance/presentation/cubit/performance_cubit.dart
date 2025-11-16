import 'package:courier_app/core/constants/app_constants.dart';
import 'package:courier_app/core/data_source/local/shared.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/performance_content.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'performance_state.dart';

class PerformanceCubit extends Cubit<PerformanceState> {
  final EarningsRepository _repo;

  PerformanceCubit(this._repo) : super(const PerformanceState.initial()) {
    load();
  }

  Future<void> load() async {
    try {
      emit(const PerformanceState.loading());

      // Get courier ID from cache
      final userData = CacheStorage.read(AppConstants.userKey, isDecoded: true);
      if (userData == null || userData['id'] == null) {
        emit(
          const PerformanceState.error(
            message: 'User not found. Please login again.',
          ),
        );
        return;
      }

      final courierId = userData['id'] as String;

      // Fetch all data in parallel
      final deliveries = await _repo.fetchTotalDeliveries(courierId);
      final earnings = await _repo.fetchTotalEarnings(courierId);
      final rating = await _repo.fetchAverageRating(courierId);
      final reviewModels = await _repo.fetchReviews(courierId);

      // Convert reviews to ReviewData - show only first 3 for performance screen
      final reviews =
          reviewModels
              .take(3)
              .map(
                (review) => ReviewData(
                  name: review.userName ?? 'Unknown User',
                  rating: review.rating,
                  comment: review.comment ?? 'No comment',
                  time: review.timeAgo,
                ),
              )
              .toList();

      emit(
        PerformanceState.loaded(
          totalDeliveries: deliveries,
          totalEarnings: earnings,
          averageRating: rating,
          reviews: reviews,
        ),
      );
    } catch (e) {
      emit(PerformanceState.error(message: e.toString()));
    }
  }
}
