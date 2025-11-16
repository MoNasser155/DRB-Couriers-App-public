import 'package:flutter/material.dart';
import '../languages/local_keys.g.dart';

enum CourierStatus {
  available,
  busy;

  String get title {
    switch (this) {
      case CourierStatus.available:
        return LocaleKeys.available;
      case CourierStatus.busy:
        return LocaleKeys.busy;
    }
  }

  String get toFirebaseValue {
    switch (this) {
      case CourierStatus.available:
        return 'available';
      case CourierStatus.busy:
        return 'busy';
    }
  }

  static CourierStatus fromFirebaseValue(String status) {
    switch (status) {
      case 'available':
        return CourierStatus.available;
      case 'busy':
        return CourierStatus.busy;
      default:
        return CourierStatus.available;
    }
  }

  Color get color {
    switch (this) {
      case CourierStatus.available:
        return Colors.green;
      case CourierStatus.busy:
        return Colors.orange;
    }
  }
}
