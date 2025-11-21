import 'package:courier_app/features/orders/presentation/widgets/order_card.dart';
import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class OrdersList extends StatelessWidget {
  final List<PackageEntity> orders;
  final Function(String) onMarkAsDelivered;
  final VoidCallback onRefresh;

  const OrdersList({
    super.key,
    required this.orders,
    required this.onMarkAsDelivered,
    required this.onRefresh,
  });

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        onRefresh();
      },
      color: const Color(0xFF18D387),
      child: ListView.builder(
        padding: EdgeInsets.symmetric(vertical: 16.h),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return OrderCard(
            package: order,
            onFinish:
                () => _showConfirmDialog(
                  context,
                  order.packageId,
                  onMarkAsDelivered,
                ),
          );
        },
      ),
    );
  }

  void _showConfirmDialog(
    BuildContext context,
    String packageId,
    Function(String) onConfirm,
  ) {
    showDialog(
      context: context,
      builder:
          (dialogContext) => AlertDialog(
            title: const Text('Confirm Delivery'),
            content: const Text(
              'Are you sure you want to mark this order as delivered?',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                  onConfirm(packageId);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Confirm'),
              ),
            ],
          ),
    );
  }
}
