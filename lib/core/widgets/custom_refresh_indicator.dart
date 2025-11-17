import 'package:flutter/material.dart';
import '../theming/app_colors.dart';

class CustomRefreshIndicator extends StatelessWidget {
  final Future<void> Function() onRefresh;
  final Widget child;

  const CustomRefreshIndicator({
    super.key,
    required this.onRefresh,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      color: AppColors.primaryColor,
      backgroundColor: Colors.white,
      strokeWidth: 2.5,
      displacement: 40.0,
      child: child,
    );
  }
}
