import 'dart:async';
import 'dart:developer' as dev;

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
    String courierId,
    DateTime startDate,
    DateTime endDate,
  ) async {
    try {
      dev.log(
        'Fetching earnings summary for courier: $courierId from $startDate to $endDate',
      );

      // Fetch completed packages for the courier within the date range
      final packagesQuery =
          await _firestore
              .collection(AppCollections.packages)
              .where('courier_id', isEqualTo: courierId)
              .where('status', isEqualTo: 'completed')
              .get();

      // Filter packages by date range and calculate earnings
      double totalBalance = 0.0;
      int totalDeliveries = 0;
      final dailyEarningsMap = <DateTime, DailyEarnings>{};

      for (final packageDoc in packagesQuery.docs) {
        final packageData = packageDoc.data();
        final createdAtStr = packageData['created_at'] as String?;

        if (createdAtStr == null) continue;

        DateTime? packageDate;
        try {
          // Try to parse the date
          packageDate = DateTime.parse(createdAtStr);
        } catch (e) {
          dev.log('Error parsing date: $createdAtStr', error: e);
          continue;
        }

        // Check if package is within date range
        if (packageDate.isBefore(startDate) || packageDate.isAfter(endDate)) {
          continue;
        }

        // Calculate price
        final price = _parsePrice(
          packageData['price'] ?? packageData['prices'],
        );
        totalBalance += price;
        totalDeliveries++;

        // Group by date for daily earnings
        final dateKey = DateTime(
          packageDate.year,
          packageDate.month,
          packageDate.day,
        );
        if (dailyEarningsMap.containsKey(dateKey)) {
          final existing = dailyEarningsMap[dateKey]!;
          dailyEarningsMap[dateKey] = DailyEarnings(
            date: existing.date,
            amount: existing.amount + price,
            deliveries: existing.deliveries + 1,
          );
        } else {
          dailyEarningsMap[dateKey] = DailyEarnings(
            date: dateKey,
            amount: price,
            deliveries: 1,
          );
        }
      }

      // Convert daily earnings map to list and fill in missing days
      final dailyEarnings = <DailyEarnings>[];
      var currentDate = DateTime(
        startDate.year,
        startDate.month,
        startDate.day,
      );
      final endDateOnly = DateTime(endDate.year, endDate.month, endDate.day);

      while (currentDate.isBefore(endDateOnly) ||
          currentDate.isAtSameMomentAs(endDateOnly)) {
        if (dailyEarningsMap.containsKey(currentDate)) {
          final earnings = dailyEarningsMap[currentDate]!;
          dailyEarnings.add(
            DailyEarnings(
              date: earnings.date,
              amount: double.parse(earnings.amount.toStringAsFixed(2)),
              deliveries: earnings.deliveries,
            ),
          );
        } else {
          // Add zero earnings for days with no deliveries
          dailyEarnings.add(
            DailyEarnings(date: currentDate, amount: 0.0, deliveries: 0),
          );
        }
        currentDate = currentDate.add(const Duration(days: 1));
      }

      // Calculate total minutes (estimate: average 30 minutes per delivery)
      final totalMinutes = totalDeliveries * 30;

      // Calculate next payout date (3 days after end date)
      final nextPayout = DateTime(endDate.year, endDate.month, endDate.day + 3);

      dev.log(
        'Earnings summary: balance=${totalBalance.toStringAsFixed(2)}, deliveries=$totalDeliveries',
      );

      return EarningsSummaryModel(
        currentBalance: double.parse(totalBalance.toStringAsFixed(2)),
        currency: 'USD',
        asAtDate: _formatAsAtDate(endDate),
        startDate: startDate,
        endDate: endDate,
        nextPayoutDate: nextPayout,
        totalMinutes: totalMinutes,
        deliveries: totalDeliveries,
        dailyEarnings: dailyEarnings,
      );
    } catch (e, stackTrace) {
      dev.log(
        'Error fetching earnings summary: $e',
        error: e,
        stackTrace: stackTrace,
      );
      // Return empty summary on error
      return EarningsSummaryModel(
        currentBalance: 0.0,
        currency: 'USD',
        asAtDate: _formatAsAtDate(endDate),
        startDate: startDate,
        endDate: endDate,
        nextPayoutDate: DateTime(endDate.year, endDate.month, endDate.day + 3),
        totalMinutes: 0,
        deliveries: 0,
        dailyEarnings: [],
      );
    }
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
        final price = _parsePrice(
          packageData['price'] ?? packageData['prices'],
        );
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
