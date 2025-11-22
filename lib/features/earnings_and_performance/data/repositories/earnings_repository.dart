import 'package:courier_app/features/earnings_and_performance/data/models/earnings_summary_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/review_model.dart';

abstract class EarningsRepository {
  Future<EarningsSummaryModel> fetchEarningsSummary(
    String courierId,
    DateTime startDate,
    DateTime endDate,
  );

  Future<List<ReviewModel>> fetchReviews(String courierId);
  Future<double> fetchAverageRating(String courierId);
  Future<int> fetchTotalDeliveries(String courierId);
  Future<double> fetchTotalEarnings(String courierId);
}
