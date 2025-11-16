import 'package:courier_app/core/constants/app_constants.dart';
import 'package:courier_app/core/data_source/local/shared.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/review_item.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/widgets/performance_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AllReviewsScreen extends StatefulWidget {
  const AllReviewsScreen({super.key});

  @override
  State<AllReviewsScreen> createState() => _AllReviewsScreenState();
}

class _AllReviewsScreenState extends State<AllReviewsScreen> {
  final _repo = EarningsRepositoryImpl();
  bool _isLoading = true;
  String? _error;
  List<ReviewData> _reviews = [];

  @override
  void initState() {
    super.initState();
    _loadReviews();
  }

  Future<void> _loadReviews() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final userData = CacheStorage.read(AppConstants.userKey, isDecoded: true);
      if (userData == null || userData['id'] == null) {
        setState(() {
          _isLoading = false;
          _error = 'User not found. Please login again.';
        });
        return;
      }

      final courierId = userData['id'] as String;
      final reviewModels = await _repo.fetchReviews(courierId);

      setState(() {
        _isLoading = false;
        _reviews =
            reviewModels
                .map(
                  (review) => ReviewData(
                    name: review.userName ?? 'Unknown User',
                    rating: review.rating,
                    comment: review.comment ?? 'No comment',
                    time: review.timeAgo,
                  ),
                )
                .toList();
      });
    } catch (e) {
      setState(() {
        _isLoading = false;
        _error = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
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
      body:
          _isLoading
              ? const Center(child: CircularProgressIndicator())
              : _error != null
              ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      _error!,
                      style: const TextStyle(color: Colors.red),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _loadReviews,
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              )
              : _reviews.isEmpty
              ? const Center(
                child: Text(
                  'No reviews yet',
                  style: TextStyle(color: Colors.white),
                ),
              )
              : ListView.separated(
                padding: EdgeInsets.only(
                  left: 20.w,
                  right: 20.w,
                  top: 16.h,
                  bottom: 100.h,
                ),
                itemCount: _reviews.length,
                separatorBuilder: (context, index) => SizedBox(height: 8.h),
                itemBuilder: (context, index) {
                  return ReviewItem(
                    name: _reviews[index].name,
                    rating: _reviews[index].rating,
                    comment: _reviews[index].comment,
                    time: _reviews[index].time,
                    showDivider: index != _reviews.length - 1,
                  );
                },
              ),
    );
  }
}
