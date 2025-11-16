import 'package:courier_app/core/widgets/custom_appbar.dart';
import 'package:courier_app/features/payment/presentation/widgets/payment_body.dart';
import 'package:flutter/material.dart';

class PaymentMethodView extends StatelessWidget {
  const PaymentMethodView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Payment Method', showBackButton: true),
      body: PaymentBody(),
    );
  }
}
