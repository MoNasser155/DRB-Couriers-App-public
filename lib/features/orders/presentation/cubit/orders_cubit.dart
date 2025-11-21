import 'dart:async';
import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:courier_app/features/orders/domain/repositories/orders_repository.dart';
import 'package:courier_app/features/orders/presentation/cubit/orders_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrdersCubit extends Cubit<OrdersState> {
  final OrdersRepository _repository;
  StreamSubscription? _ordersSubscription;
  String? _currentCourierId;

  OrdersCubit(this._repository) : super(const OrdersState.initial()) {
    _initializeAndLoadOrders();
  }

  void _initializeAndLoadOrders() {
    _currentCourierId = _getCourierId();

    if (_currentCourierId == null || _currentCourierId!.isEmpty) {
      emit(const OrdersState.error('User not found. Please login again.'));
      return;
    }

    loadOrders(_currentCourierId!);
  }

  String? _getCourierId() {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    return user?.userId;
  }

  void loadOrders(String courierId) {
    emit(const OrdersState.loading());

    _ordersSubscription?.cancel();
    _ordersSubscription = _repository
        .getAcceptedOrders(courierId)
        .listen(
          (either) {
            either.fold(
              (error) => emit(OrdersState.error(error)),
              (orders) => emit(OrdersState.loaded(orders)),
            );
          },
          onError: (error) {
            emit(OrdersState.error(error.toString()));
          },
        );
  }

  Future<void> markAsDelivered(String packageId) async {
    final result = await _repository.markAsDelivered(packageId);
    result.fold(
      (error) => emit(OrdersState.error(error)),
      (_) => emit(OrdersState.deliverySuccess(packageId)),
    );
  }

  void reloadOrders() {
    if (_currentCourierId != null && _currentCourierId!.isNotEmpty) {
      loadOrders(_currentCourierId!);
    }
  }

  @override
  Future<void> close() {
    _ordersSubscription?.cancel();
    return super.close();
  }
}
