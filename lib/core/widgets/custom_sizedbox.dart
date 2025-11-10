import 'package:flutter/material.dart';

/// Extension on num to create SizedBox widgets easily.
/// how to use:
///  15.boxH => SizedBox(height: 15);
extension BoxExtension on num {
  SizedBox get box => SizedBox(width: toDouble(), height: toDouble());

  SizedBox get boxW => SizedBox(width: toDouble());

  SizedBox get boxH => SizedBox(height: toDouble());
}
