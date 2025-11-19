import 'dart:async';
import 'dart:developer' as dev;
import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:courier_app/core/constants/app_collections.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/earnings_summary_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/models/review_model.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository.dart';

class EarningsRepositoryImpl implements EarningsRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  EarningsRepositoryImpl();

  @override
  Future<EarningsSummaryModel> fetchEarningsSummary(
    DateTime startDate,
    DateTime endDate,
  ) async {
    // simulate network delay
    await Future.delayed(const Duration(milliseconds: 300));

    final weekIndex = _weekIndex(startDate);
    final rnd = Random(weekIndex);

    final balance = 200 + rnd.nextDouble() * 1200 + (weekIndex % 5) * 10;
    final deliveries = 10 + rnd.nextInt(50) + (weekIndex % 7);
    final totalMinutes = 30 * 60 + rnd.nextInt(5) * 60 + (weekIndex % 60);

    final nextPayout = DateTime(endDate.year, endDate.month, endDate.day + 3);

    // Generate daily earnings data
    final dailyEarnings = _generateDailyEarnings(startDate, endDate, rnd);

    return EarningsSummaryModel(
      currentBalance: double.parse(balance.toStringAsFixed(2)),
      currency: 'USD',
      asAtDate: _formatAsAtDate(endDate),
      startDate: startDate,
      endDate: endDate,
      nextPayoutDate: nextPayout,
      totalMinutes: totalMinutes,
      deliveries: deliveries,
      dailyEarnings: dailyEarnings,
    );
  }

  int _weekIndex(DateTime date) {
    final epoch = DateTime(1970);
    final days = date.difference(epoch).inDays;
    return (days / 7).floor();
  }

  List<DailyEarnings> _generateDailyEarnings(
    DateTime startDate,
    DateTime endDate,
    Random rnd,
  ) {
    final dailyList = <DailyEarnings>[];
    var currentDate = startDate;

    while (currentDate.isBefore(endDate) ||
        currentDate.isAtSameMomentAs(endDate)) {
      // Generate varying amounts for each day
      final dayOfWeek = currentDate.weekday;
      final baseAmount = 50.0 + rnd.nextDouble() * 150;

      // Friday and Saturday typically have higher earnings
      final multiplier = (dayOfWeek == 5 || dayOfWeek == 6) ? 1.5 : 1.0;
      final amount = baseAmount * multiplier;

      final dayDeliveries = 3 + rnd.nextInt(8);

      dailyList.add(
        DailyEarnings(
          date: currentDate,
          amount: double.parse(amount.toStringAsFixed(2)),
          deliveries: dayDeliveries,
        ),
      );

      currentDate = currentDate.add(const Duration(days: 1));
    }

    return dailyList;
  }

  String _formatAsAtDate(DateTime date) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}';
  }

  @override
  Future<List<ReviewModel>> fetchReviews(String courierId) async {
    try {
      dev.log('Fetching reviews for courier: $courierId');

      // Try with orderBy first, if it fails (missing index), try without orderBy
      QuerySnapshot<Map<String, dynamic>> reviewsQuery;
      try {
        reviewsQuery =
            await _firestore
                .collection(AppCollections.reviews)
                .where('courier_id', isEqualTo: courierId)
                .orderBy('created_at', descending: true)
                .get();
      } on FirebaseException catch (e) {
        if (e.code == 'failed-precondition') {
          // Missing index, try without orderBy
          dev.log('Firestore index missing, fetching without orderBy');
          reviewsQuery =
              await _firestore
                  .collection(AppCollections.reviews)
                  .where('courier_id', isEqualTo: courierId)
                  .get();
        } else {
          rethrow;
        }
      }

      dev.log('Found ${reviewsQuery.docs.length} reviews');

      final reviews = <ReviewModel>[];

      // Fetch user names for each review
      for (final reviewDoc in reviewsQuery.docs) {
        try {
          final reviewData = reviewDoc.data();
          dev.log('Review data: ${reviewData.toString()}');

          final review = ReviewModel.fromFireStore(reviewData, reviewDoc.id);

          // Fetch user name from user collection
          if (review.userId.isNotEmpty) {
            try {
              final userDoc =
                  await _firestore
                      .collection(AppCollections.user)
                      .doc(review.userId)
                      .get();

              if (userDoc.exists) {
                final userData = userDoc.data()!;
                final userName =
                    userData['name'] as String? ??
                    userData['username'] as String? ??
                    'Unknown User';
                reviews.add(
                  ReviewModel(
                    reviewId: review.reviewId,
                    courierId: review.courierId,
                    userId: review.userId,
                    packageId: review.packageId,
                    rating: review.rating,
                    comment: review.comment,
                    createdAt: review.createdAt,
                    lastUpdate: review.lastUpdate,
                    userName: userName,
                  ),
                );
              } else {
                dev.log('User not found for userId: ${review.userId}');
                reviews.add(review);
              }
            } catch (e) {
              dev.log('Error fetching user for review: $e');
              // If user fetch fails, add review without name
              reviews.add(review);
            }
          } else {
            dev.log('Review has empty userId');
            reviews.add(review);
          }
        } catch (e) {
          dev.log('Error processing review: $e');
          // Skip this review if there's an error
        }
      }

      // Sort by created_at if we fetched without orderBy
      if (reviews.length > 1) {
        reviews.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      }

      dev.log('Returning ${reviews.length} reviews');
      return reviews;
    } catch (e, stackTrace) {
      dev.log('Error fetching reviews: $e', error: e, stackTrace: stackTrace);
      return [];
    }
  }

  @override
  Future<double> fetchAverageRating(String courierId) async {
    try {
      final reviewsQuery =
          await _firestore
              .collection(AppCollections.reviews)
              .where('courier_id', isEqualTo: courierId)
              .get();

      if (reviewsQuery.docs.isEmpty) {
        return 0.0;
      }

      double totalRating = 0.0;
      int count = 0;

      for (final reviewDoc in reviewsQuery.docs) {
        final reviewData = reviewDoc.data();
        final rating = (reviewData['rating'] as num?)?.toDouble();
        if (rating != null && rating > 0) {
          totalRating += rating;
          count++;
        }
      }

      if (count == 0) {
        return 0.0;
      }

      final averageRating = totalRating / count;
      return double.parse(averageRating.toStringAsFixed(1));
    } catch (e) {
      return 0.0;
    }
  }

  @override
  Future<int> fetchTotalDeliveries(String courierId) async {
    try {
      final packagesQuery =
          await _firestore
              .collection(AppCollections.packages)
              .where('courier_id', isEqualTo: courierId)
              .where('status', isEqualTo: 'completed')
              .get();

      return packagesQuery.docs.length;
    } catch (e) {
      return 0;
    }
  }

  @override
  Future<double> fetchTotalEarnings(String courierId) async {
    try {
      final packagesQuery =
          await _firestore
              .collection(AppCollections.packages)
              .where('courier_id', isEqualTo: courierId)
              .where('status', isEqualTo: 'completed')
              .get();

      double totalEarnings = 0.0;

      for (final packageDoc in packagesQuery.docs) {
        final packageData = packageDoc.data();
        final price = _parsePrice(packageData['prices']);
        totalEarnings += price;
      }

      return double.parse(totalEarnings.toStringAsFixed(2));
    } catch (e) {
      return 0.0;
    }
  }

  double _parsePrice(dynamic price) {
    if (price == null) return 0.0;
    if (price is num) return price.toDouble();
    if (price is String) {
      return double.tryParse(price) ?? 0.0;
    }
    return 0.0;
  }
}
