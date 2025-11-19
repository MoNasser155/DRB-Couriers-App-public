import 'package:flutter/material.dart';

import '../../../../../../core/widgets/custom_appbar.dart';
import '../widgets/support_body.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Support', showBackButton: true),
      body: const SupportBody(),
    );
  }
}
