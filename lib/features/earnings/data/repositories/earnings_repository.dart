import 'package:courier_app/features/earnings/data/models/earnings_summary_model.dart';

abstract class EarningsRepository {
  Future<EarningsSummaryModel> fetchEarningsSummary(
    DateTime startDate,
    DateTime endDate,
  );
}
