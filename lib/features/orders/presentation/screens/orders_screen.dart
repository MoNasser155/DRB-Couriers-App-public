import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/features/orders/data/repositories/orders_repository_impl.dart';
import 'package:courier_app/features/orders/presentation/cubit/orders_cubit.dart';
import 'package:courier_app/features/orders/presentation/cubit/orders_state.dart';
import 'package:courier_app/features/orders/presentation/widgets/orders_empty_state.dart';
import 'package:courier_app/features/orders/presentation/widgets/orders_error_state.dart';
import 'package:courier_app/features/orders/presentation/widgets/orders_list.dart';
import 'package:courier_app/features/orders/presentation/widgets/orders_loading_shimmer.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => OrdersCubit(OrdersRepositoryImpl()),
      child: Scaffold(
        appBar: AppBar(
          title: Text('orders.my_orders'.tr()),
          leading: Container(),
        ),
        body: BlocConsumer<OrdersCubit, OrdersState>(
          listener: (context, state) {
            state.whenOrNull(
              deliverySuccess: (packageId) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('orders.order_marked_delivered'.tr()),
                    backgroundColor: context.colorScheme.primary,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
                context.read<OrdersCubit>().reloadOrders();
              },
              error: (message) {
                if (!message.contains('User not found')) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(message),
                      backgroundColor: Colors.red,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              },
            );
          },
          builder: (context, state) {
            return state.when(
              initial: () => const OrdersLoadingShimmer(),
              loading: () => const OrdersLoadingShimmer(),
              error:
                  (message) => OrdersErrorState(
                    message: message,
                    onRetry: () => context.read<OrdersCubit>().reloadOrders(),
                  ),
              loaded: (orders) {
                if (orders.isEmpty) {
                  return const OrdersEmptyState();
                }
                return OrdersList(
                  orders: orders,
                  onMarkAsDelivered: (packageId) {
                    context.read<OrdersCubit>().markAsDelivered(packageId);
                  },
                  onRefresh: () {
                    context.read<OrdersCubit>().reloadOrders();
                  },
                );
              },
              deliverySuccess: (_) => const OrdersLoadingShimmer(),
            );
          },
        ),
      ),
    );
  }
}
