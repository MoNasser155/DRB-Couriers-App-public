import 'package:courier_app/features/packages_screen/data/entities/package_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'orders_state.freezed.dart';

@freezed
class OrdersState with _$OrdersState {
  const factory OrdersState.initial() = _Initial;
  const factory OrdersState.loading() = _Loading;
  const factory OrdersState.loaded(List<PackageEntity> orders) = _Loaded;
  const factory OrdersState.error(String message) = _Error;
  const factory OrdersState.deliverySuccess(String packageId) =
      _DeliverySuccess;
}
