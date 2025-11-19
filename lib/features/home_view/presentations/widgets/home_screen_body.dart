import 'package:courier_app/core/helpers/base_extensions/context/padding.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/helpers/helper_methods/spacing.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/earnings_cubit.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/cubit/earnings_state.dart';
import 'package:courier_app/features/home_view/presentations/widgets/balance_section.dart';
import 'package:courier_app/features/home_view/presentations/widgets/home_header.dart';
import 'package:courier_app/features/home_view/presentations/widgets/request_header.dart';
import 'package:courier_app/features/home_view/presentations/widgets/requests_section.dart';
import 'package:courier_app/features/home_view/presentations/widgets/search_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeScreenBody extends StatefulWidget {
  const HomeScreenBody({super.key});

  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> {
  bool _isBalanceVisible = true;
  final TextEditingController _searchController = TextEditingController();

  void _toggleBalanceVisibility() {
    setState(() {
      _isBalanceVisible = !_isBalanceVisible;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: context.symmetric(horizontal: 20),
        child: Column(
          children: [
            verticalSpace(12),
            const HomeHeader(),
            verticalSpace(12),
            BlocBuilder<EarningsCubit, EarningsState>(
              builder: (context, state) {
                return state.maybeWhen(
                  loaded: (summary, stats, payout) {
                    return BalanceSection(
                      onTap: _toggleBalanceVisibility,
                      balance: summary.currentBalance,
                      isBalanceVisible: _isBalanceVisible,
                    );
                  },
                  loading:
                      () => const Center(child: CircularProgressIndicator()),
                  error: (message) => Center(child: Text(message)),
                  orElse: () => const SizedBox.shrink(),
                );
              },
            ),
              Divider(
              color: context.colorScheme.onSecondaryFixed,
              thickness: 0.8,
              height: 28.h,
            ),
            SearchSection(searchController: _searchController),
            verticalSpace(12),
            const RequestHeader(),
            verticalSpace(12),
            const RequestsSection(),
            verticalSpace(kBottomNavigationBarHeight * 1.7),
          ],
        ),
      ),
    );
  }
}
