import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BalanceCard extends StatelessWidget {
  final double balance;
  final String asAtDate;
  final String currency;

  const BalanceCard({
    super.key,
    required this.balance,
    required this.asAtDate,
    this.currency = 'USD',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 103.h,
      padding: EdgeInsets.all(15.w),
      decoration: BoxDecoration(
        color: const Color(0xFFD1E5E6),
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Current Balance ($currency)',
                style: TextStyle(
                  fontSize: 10.sp,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 11.h),
              Text(
                'As at $asAtDate',
                style: TextStyle(
                  fontSize: 12.sp,
                  color: Color(0xFF111111),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),

          Padding(
            padding: EdgeInsets.only(top: 5.h),
            child: Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: '\$ ',
                    style: TextStyle(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111111),
                      height: 1,
                    ),
                  ),
                  TextSpan(
                    text: balance.toStringAsFixed(2),
                    style: TextStyle(
                      fontSize: 32.sp,
                      fontWeight: FontWeight.w900,
                      color: Color(0xFF111111),
                      height: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
