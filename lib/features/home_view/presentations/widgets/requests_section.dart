import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/features/home_view/presentations/widgets/request_card.dart';
import 'package:flutter/material.dart';

class RequestsSection extends StatelessWidget {
  const RequestsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 10,
      itemBuilder:
          (context, index) =>
              Padding(padding: context.only(bottom: 8), child: RequestCard()),
    );
  }
}
