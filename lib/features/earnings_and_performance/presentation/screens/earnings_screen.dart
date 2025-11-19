import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_shimmer.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_content.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/earnings_tab_bar.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/earnings_cubit.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/earnings_state.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/screens/performance_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/routing/routes.dart';

class EarningsScreen extends StatefulWidget {
  const EarningsScreen({super.key});

  @override
  State<EarningsScreen> createState() => _EarningsScreenState();
}

class _EarningsScreenState extends State<EarningsScreen> {
  late PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int page) {
    setState(() {
      _currentPage = page;
    });
  }

  void _onTabTapped(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) {
        final cubit = EarningsCubit(EarningsRepositoryImpl());
        cubit.initRange(DateTime.now());
        return cubit;
      },
      child: SafeArea(
        child: Scaffold(
          body: Column(
            children: [
              SizedBox(height: 10.h),
              EarningsTabBar(
                currentPage: _currentPage,
                onTabTapped: _onTabTapped,
              ),
              SizedBox(height: 8.h),
              Expanded(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: _onPageChanged,
                  children: [_buildEarningsTab(), const PerformanceScreen()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEarningsTab() {
    return BlocBuilder<EarningsCubit, EarningsState>(
      builder: (context, state) {
        return state.when(
          initial: () => const Center(child: SizedBox.shrink()),
          loading: () => const EarningsShimmer(),
          error: (msg) => Center(child: Text(msg)),
          loaded:
              (summary, stats, payout) => SingleChildScrollView(
                child: EarningsContent(
                  startDate: summary.startDate,
                  endDate: summary.endDate,
                  balance: summary.currentBalance,
                  asAtDate: summary.asAtDate,
                  nextPayoutDate:
                      payout?.date.toLocal().toIso8601String().split('T').first,
                  timeValue: stats?.readableTime ?? '',
                  deliveriesValue: '${summary.deliveries}',
                  onPrevious:
                      () => context.read<EarningsCubit>().previousWeek(),
                  onNext: () => context.read<EarningsCubit>().nextWeek(),
                  onSeeDetails: () {
                    Navigator.pushNamed(
                      context,
                      Routes.earningsDetailsScreen,
                      arguments: {
                        'startDate': summary.startDate,
                        'endDate': summary.endDate,
                        'currentBalance': summary.currentBalance,
                        'deliveries': summary.deliveries,
                        'readableTime': stats?.readableTime ?? '0h 0m',
                        'dailyEarnings': summary.dailyEarnings,
                      },
                    );
                  },
                ),
              ),
        );
      },
    );
  }
}
