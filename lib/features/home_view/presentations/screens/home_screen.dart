import 'dart:developer';

import 'package:courier_app/features/home_view/presentations/widgets/home_screen_body.dart';
import 'package:flutter/material.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/data_source/local/shared.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = CacheStorage.read(AppConstants.userKey, isDecoded: true);
    log(user.toString());
    return Scaffold(body: const SafeArea(child: HomeScreenBody()));
  }
}
