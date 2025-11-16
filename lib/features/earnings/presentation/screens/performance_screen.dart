import 'package:flutter/material.dart';
import '../widgets/performance_content.dart';
import 'all_reviews_screen.dart';

class PerformanceScreen extends StatelessWidget {
  const PerformanceScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = [
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 4.8,
        comment: 'Good delivery experience overall.',
        time: '1 Day Ago',
      ),
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 5.0,
        comment: 'Very punctual and professional.',
        time: '4 Weeks Ago',
      ),
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 4.5,
        comment: 'Quick and reliable service.',
        time: '2 Weeks Ago',
      ),
    ];

    return SingleChildScrollView(
      child: PerformanceContent(
        totalDeliveries: '298',
        totalEarnings: '\$150',
        totalRating: '4.8',
        reviews: reviews,
        onViewAllReviews: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const AllReviewsScreen()),
          );
        },
      ),
    );
  }
}
