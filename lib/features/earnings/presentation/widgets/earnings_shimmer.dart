import 'package:flutter/material.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:courier_app/features/earnings/presentation/widgets/balance_card.dart';
import 'package:courier_app/features/earnings/presentation/widgets/date_range_selector.dart';
import 'package:courier_app/features/earnings/presentation/widgets/info_row.dart';

class EarningsShimmer extends StatelessWidget {
  const EarningsShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final mockStartDate = DateTime(2024, 11, 1);
    final mockEndDate = DateTime(2024, 11, 7);

    return Skeletonizer(
      enabled: true,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 30),

            DateRangeSelector(
              startDate: mockStartDate,
              endDate: mockEndDate,
              onPrevious: null,
              onNext: null,
            ),

            const SizedBox(height: 35),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: BalanceCard(balance: 1234.56, asAtDate: 'Nov 14'),
            ),

            const SizedBox(height: 16),

            const Text(
              'Next Payout due on 2024-11-20',
              style: TextStyle(fontSize: 12, color: Color(0xFF535353)),
            ),

            const SizedBox(height: 54),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  InfoRow(label: 'Time', value: '8 Hours 30 Minutes'),
                  InfoRow(label: 'Deliveries', value: '42'),
                ],
              ),
            ),

            const SizedBox(height: 24),

            TextButton(
              onPressed: null,
              style: TextButton.styleFrom(
                padding: EdgeInsets.zero,
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
              child: const Text(
                'See Details',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF091425),
                  decoration: TextDecoration.underline,
                  decorationColor: Color(0xFF091425),
                ),
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}
