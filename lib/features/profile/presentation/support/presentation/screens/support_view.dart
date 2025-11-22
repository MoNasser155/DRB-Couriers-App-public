import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../../core/widgets/custom_appbar.dart';
import '../widgets/support_body.dart';

class SupportView extends StatelessWidget {
  const SupportView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'profile.support_title'.tr(),
        showBackButton: true,
      ),
      body: const SupportBody(),
    );
  }
}
