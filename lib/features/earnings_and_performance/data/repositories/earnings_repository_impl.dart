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

  @override
  Future<List<Map<String, dynamic>>> addTestPackages(String courierId) async {
    try {
      dev.log('Adding 5 test packages for courier: $courierId');
      final now = DateTime.now();
      const testUserId = 'test_user_123';

      final packages = [
        {
          'package_id': 'pkg_${DateTime.now().millisecondsSinceEpoch}_001',
          'user_id': testUserId,
          'courier_id': courierId,
          'delivery_type': 'standard',
          'status': 'completed',
          'pickup_location': {
            'latitude': 40.7128,
            'longitude': -74.0060,
            'address': '123 Main St, New York, NY',
          },
          'drop_off_location': {
            'latitude': 40.7580,
            'longitude': -73.9855,
            'address': '456 Broadway, New York, NY',
          },
          'package_details': {
            'is_fragile': false,
            'size': 'medium',
            'weight': '2.5kg',
            'package_content': 'Electronics',
          },
          'payment': {
            'payment_method': 'credit_card',
            'payment_id': 'pay_001',
            'payment_status': 'paid',
          },
          'price': 25.50,
          'notes': 'Handle with care',
          'created_at': now.subtract(const Duration(days: 5)).toIso8601String(),
          'delivered_at':
              now.subtract(const Duration(days: 5, hours: 2)).toIso8601String(),
          'recipient_info': {
            'name': 'John Doe',
            'phone': '+1234567890',
            'address': '456 Broadway, New York, NY',
          },
        },
        {
          'package_id': 'pkg_${DateTime.now().millisecondsSinceEpoch}_002',
          'user_id': testUserId,
          'courier_id': courierId,
          'delivery_type': 'express',
          'status': 'completed',
          'pickup_location': {
            'latitude': 40.7505,
            'longitude': -73.9934,
            'address': '789 Park Ave, New York, NY',
          },
          'drop_off_location': {
            'latitude': 40.7614,
            'longitude': -73.9776,
            'address': '321 Central Park, New York, NY',
          },
          'package_details': {
            'is_fragile': true,
            'size': 'small',
            'weight': '1.0kg',
            'package_content': 'Glass items',
          },
          'payment': {
            'payment_method': 'cash',
            'payment_id': 'pay_002',
            'payment_status': 'paid',
          },
          'price': 35.75,
          'notes': 'Fragile - handle carefully',
          'created_at': now.subtract(const Duration(days: 4)).toIso8601String(),
          'delivered_at':
              now.subtract(const Duration(days: 4, hours: 1)).toIso8601String(),
          'recipient_info': {
            'name': 'Jane Smith',
            'phone': '+1234567891',
            'address': '321 Central Park, New York, NY',
          },
        },
        {
          'package_id': 'pkg_${DateTime.now().millisecondsSinceEpoch}_003',
          'user_id': testUserId,
          'courier_id': courierId,
          'delivery_type': 'standard',
          'status': 'completed',
          'pickup_location': {
            'latitude': 40.7282,
            'longitude': -73.9942,
            'address': '555 5th Ave, New York, NY',
          },
          'drop_off_location': {
            'latitude': 40.7489,
            'longitude': -73.9680,
            'address': '888 Lexington Ave, New York, NY',
          },
          'package_details': {
            'is_fragile': false,
            'size': 'large',
            'weight': '5.0kg',
            'package_content': 'Clothing',
          },
          'payment': {
            'payment_method': 'credit_card',
            'payment_id': 'pay_003',
            'payment_status': 'paid',
          },
          'price': 42.00,
          'notes': 'Standard delivery',
          'created_at': now.subtract(const Duration(days: 3)).toIso8601String(),
          'delivered_at':
              now.subtract(const Duration(days: 3, hours: 3)).toIso8601String(),
          'recipient_info': {
            'name': 'Bob Johnson',
            'phone': '+1234567892',
            'address': '888 Lexington Ave, New York, NY',
          },
        },
        {
          'package_id': 'pkg_${DateTime.now().millisecondsSinceEpoch}_004',
          'user_id': testUserId,
          'courier_id': courierId,
          'delivery_type': 'express',
          'status': 'completed',
          'pickup_location': {
            'latitude': 40.7589,
            'longitude': -73.9851,
            'address': '999 Times Square, New York, NY',
          },
          'drop_off_location': {
            'latitude': 40.7505,
            'longitude': -73.9934,
            'address': '111 Madison Ave, New York, NY',
          },
          'package_details': {
            'is_fragile': false,
            'size': 'medium',
            'weight': '3.0kg',
            'package_content': 'Documents',
          },
          'payment': {
            'payment_method': 'credit_card',
            'payment_id': 'pay_004',
            'payment_status': 'paid',
          },
          'price': 55.25,
          'notes': 'Urgent delivery',
          'created_at': now.subtract(const Duration(days: 2)).toIso8601String(),
          'delivered_at':
              now.subtract(const Duration(days: 2, hours: 1)).toIso8601String(),
          'recipient_info': {
            'name': 'Alice Williams',
            'phone': '+1234567893',
            'address': '111 Madison Ave, New York, NY',
          },
        },
        {
          'package_id': 'pkg_${DateTime.now().millisecondsSinceEpoch}_005',
          'user_id': testUserId,
          'courier_id': courierId,
          'delivery_type': 'standard',
          'status': 'completed',
          'pickup_location': {
            'latitude': 40.7145,
            'longitude': -74.0071,
            'address': '222 Wall St, New York, NY',
          },
          'drop_off_location': {
            'latitude': 40.7282,
            'longitude': -73.9942,
            'address': '333 Greenwich St, New York, NY',
          },
          'package_details': {
            'is_fragile': true,
            'size': 'small',
            'weight': '1.5kg',
            'package_content': 'Food items',
          },
          'payment': {
            'payment_method': 'cash',
            'payment_id': 'pay_005',
            'payment_status': 'paid',
          },
          'price': 18.90,
          'notes': 'Keep refrigerated',
          'created_at': now.subtract(const Duration(days: 1)).toIso8601String(),
          'delivered_at':
              now.subtract(const Duration(days: 1, hours: 2)).toIso8601String(),
          'recipient_info': {
            'name': 'Charlie Brown',
            'phone': '+1234567894',
            'address': '333 Greenwich St, New York, NY',
          },
        },
      ];

      final addedPackages = <Map<String, dynamic>>[];

      for (final package in packages) {
        try {
          await _firestore
              .collection(AppCollections.packages)
              .doc(package['package_id'] as String)
              .set(package);
          addedPackages.add(package);
          dev.log('✓ Added package: ${package['package_id']}');
        } catch (e) {
          dev.log('✗ Error adding package ${package['package_id']}: $e');
        }
      }

      dev.log('Successfully added ${addedPackages.length} packages');
      return addedPackages;
    } catch (e, stackTrace) {
      dev.log(
        'Error adding test packages: $e',
        error: e,
        stackTrace: stackTrace,
      );
      return [];
    }
  }
}
