import 'package:flutter/material.dart';

enum CourierStatus {
  available,
  busy;

  String get title {
    switch (this) {
      case CourierStatus.available:
        return 'Available';
      case CourierStatus.busy:
        return 'Busy';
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
