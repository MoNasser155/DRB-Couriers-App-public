import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/performance_cubit.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/performance_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../widgets/performance_content.dart';
import 'all_reviews_screen.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => PerformanceCubit(EarningsRepositoryImpl()),
      child: BlocBuilder<PerformanceCubit, PerformanceState>(
        builder: (context, state) {
          return state.when(
            initial: () => const Center(child: SizedBox.shrink()),
            loading: () => const Center(child: CircularProgressIndicator()),
            error:
                (message) => Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        message,
                        style: const TextStyle(color: Colors.red),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton(
                        onPressed:
                            () => context.read<PerformanceCubit>().load(),
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                ),
            loaded: (totalDeliveries, totalEarnings, averageRating, reviews) {
              return SingleChildScrollView(
                child: PerformanceContent(
                  totalDeliveries: '$totalDeliveries',
                  totalEarnings: '\$${totalEarnings.toStringAsFixed(2)}',
                  totalRating: '${averageRating.toStringAsFixed(1)}',
                  reviews: reviews,
                  onViewAllReviews: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const AllReviewsScreen(),
                      ),
                    );
                  },
                ),
              );
            },
          );
        },
      ),
    );
  }
}
