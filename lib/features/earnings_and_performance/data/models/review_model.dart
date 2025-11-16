import 'package:cloud_firestore/cloud_firestore.dart';

class ReviewModel {
  final String reviewId;
  final String courierId;
  final String userId;
  final String packageId;
  final double rating;
  final String? comment;
  final DateTime createdAt;
  final DateTime? lastUpdate;
  final String? userName; // Fetched from user collection

  ReviewModel({
    required this.reviewId,
    required this.courierId,
    required this.userId,
    required this.packageId,
    required this.rating,
    this.comment,
    required this.createdAt,
    this.lastUpdate,
    this.userName,
  });

  factory ReviewModel.fromFireStore(
    Map<String, dynamic> data,
    String documentId,
  ) {
    return ReviewModel(
      reviewId: documentId,
      courierId: data['courier_id'] as String? ?? '',
      userId: data['user_id'] as String? ?? '',
      packageId: data['package_id'] as String? ?? '',
      rating: (data['rating'] as num?)?.toDouble() ?? 0.0,
      comment: data['comment'] as String?,
      createdAt: _parseDateTime(data['created_at']),
      lastUpdate:
          data['last_update'] != null
              ? _parseDateTime(data['last_update'])
              : null,
    );
  }

  static DateTime _parseDateTime(dynamic dateValue) {
    if (dateValue == null) return DateTime.now();
    if (dateValue is DateTime) return dateValue;
    if (dateValue is String) {
      try {
        return DateTime.parse(dateValue);
      } catch (e) {
        return DateTime.now();
      }
    }
    if (dateValue is Timestamp) {
      return dateValue.toDate();
    }
    return DateTime.now();
  }

  String get timeAgo {
    final now = DateTime.now();
    final difference = now.difference(createdAt);

    if (difference.inDays > 0) {
      if (difference.inDays == 1) return '1 Day Ago';
      if (difference.inDays < 7) return '${difference.inDays} Days Ago';
      if (difference.inDays < 30) {
        final weeks = (difference.inDays / 7).floor();
        return weeks == 1 ? '1 Week Ago' : '$weeks Weeks Ago';
      }
      if (difference.inDays < 365) {
        final months = (difference.inDays / 30).floor();
        return months == 1 ? '1 Month Ago' : '$months Months Ago';
      }
      final years = (difference.inDays / 365).floor();
      return years == 1 ? '1 Year Ago' : '$years Years Ago';
    } else if (difference.inHours > 0) {
      return difference.inHours == 1
          ? '1 Hour Ago'
          : '${difference.inHours} Hours Ago';
    } else if (difference.inMinutes > 0) {
      return difference.inMinutes == 1
          ? '1 Minute Ago'
          : '${difference.inMinutes} Minutes Ago';
    } else {
      return 'Just Now';
    }
  }
}
