import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/home_view/presentations/widgets/balance_section.dart';
import 'package:courier_app/features/home_view/presentations/widgets/home_header.dart';
import 'package:courier_app/features/home_view/presentations/widgets/request_header.dart';
import 'package:courier_app/features/home_view/presentations/widgets/requests_section.dart';
import 'package:courier_app/features/home_view/presentations/widgets/search_section.dart';
import 'package:flutter/material.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 20, vertical: 12),
        child: Column(
          children: [
            const HomeHeader(),
            verticalSpace(12),
            const BalanceSection(),
            verticalSpace(12),
            const SearchSection(),
            verticalSpace(12),
            const RequestHeader(),
            verticalSpace(12),
            const RequestsSection(),
          ],
        ),
      ),
    );
  }
}
