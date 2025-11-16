import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_content.dart';

class EarningsShimmer extends StatelessWidget {
  const EarningsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final mockStartDate = DateTime(2024, 11, 1);
    final mockEndDate = DateTime(2024, 11, 7);

    return Skeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        child: EarningsContent(
          startDate: mockStartDate,
          endDate: mockEndDate,
          balance: 1234.56,
          asAtDate: 'Nov 14',
          nextPayoutDate: '2024-11-20',
          timeValue: '8 Hours 30 Minutes',
          deliveriesValue: '42',
          onPrevious: null,
          onNext: null,
          onSeeDetails: null,
        ),
      ),
    );
  }
}
