import 'package:courier_app/features/earnings/presentation/widgets/review_item.dart';
import 'package:courier_app/features/earnings/presentation/widgets/performance_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllReviewsScreen extends StatelessWidget {
  const AllReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data - replace with actual data from API
    final reviews = [
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 4.5,
        comment: 'Quick and reliable service.',
        time: '1 Day Ago',
      ),
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 4.5,
        comment: 'Excellent communication throughout the process.',
        time: '2 Weeks Ago',
      ),
      const ReviewData(
        name: 'Mohamed Elsayed',
        rating: 4.5,
        comment: 'Fast delivery and friendly service.',
        time: '2 Weeks Ago',
      ),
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

    return Scaffold(
      backgroundColor: const Color(0xFF092325),
      appBar: AppBar(
        backgroundColor: const Color(0xFF092325),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
        title: Text(
          'All Reviews',
          style: TextStyle(
            fontSize: 16.sp,
            fontWeight: FontWeight.w900,
            color: Colors.white,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView.separated(
        padding: EdgeInsets.only(
          left: 20.w,
          right: 20.w,
          top: 16.h,
          bottom: 100.h,
        ),
        itemCount: reviews.length,
        separatorBuilder: (context, index) => SizedBox(height: 8.h),
        itemBuilder: (context, index) {
          return ReviewItem(
            name: reviews[index].name,
            rating: reviews[index].rating,
            comment: reviews[index].comment,
            time: reviews[index].time,
            showDivider: index != reviews.length - 1,
          );
        },
      ),
    );
  }
}
