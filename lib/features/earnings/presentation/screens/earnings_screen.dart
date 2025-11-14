import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/earnings/presentation/widgets/balance_card.dart';
import 'package:courier_app/features/earnings/presentation/widgets/date_range_selector.dart';
import 'package:courier_app/features/earnings/presentation/widgets/info_row.dart';
import 'package:courier_app/features/earnings/presentation/widgets/earnings_shimmer.dart';
import 'package:courier_app/features/earnings/presentation/cubit/earnings_cubit.dart';
import 'package:courier_app/features/earnings/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/earnings/presentation/cubit/earnings_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EarningsScreen extends StatelessWidget {
  const EarningsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = EarningsCubit(EarningsRepositoryImpl());
        cubit.initRange(DateTime.now());
        return cubit;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: CustomAppBar(title: 'Earnings'),
        body: Column(
          children: [
            Expanded(
              child: BlocBuilder<EarningsCubit, EarningsState>(
                builder: (context, state) {
                  return state.when(
                    initial: () => const Center(child: SizedBox.shrink()),
                    loading: () => const EarningsShimmer(),
                    error: (msg) => Center(child: Text(msg)),
                    loaded:
                        (summary, stats, payout) => SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const SizedBox(height: 30),

                              DateRangeSelector(
                                startDate: summary.startDate,
                                endDate: summary.endDate,
                                onPrevious:
                                    () =>
                                        context
                                            .read<EarningsCubit>()
                                            .previousWeek(),
                                onNext:
                                    () =>
                                        context
                                            .read<EarningsCubit>()
                                            .nextWeek(),
                              ),

                              const SizedBox(height: 35),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: BalanceCard(
                                  balance: summary.currentBalance,
                                  asAtDate: summary.asAtDate,
                                ),
                              ),

                              const SizedBox(height: 16),

                              Text(
                                'Next Payout due on ${payout?.date.toLocal().toIso8601String().split('T').first ?? ''}',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: Color(0xFF535353),
                                ),
                              ),

                              const SizedBox(height: 54),

                              Padding(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 24,
                                ),
                                child: Column(
                                  children: [
                                    InfoRow(
                                      label: 'Time',
                                      value: stats?.readableTime ?? '',
                                    ),
                                    InfoRow(
                                      label: 'Deliveries',
                                      value: '${summary.deliveries}',
                                    ),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 24),

                              TextButton(
                                onPressed: () {},
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  minimumSize: Size.zero,
                                  tapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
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
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
