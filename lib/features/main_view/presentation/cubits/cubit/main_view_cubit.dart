import 'package:courier_app/core/constants/app_assets.dart';
import 'package:courier_app/core/di/services_locator.dart';
import 'package:courier_app/features/auth/data/repos/auth_repo.dart';
import 'package:courier_app/features/earnings_and_performance/data/repositories/earnings_repository_impl.dart';
import 'package:courier_app/features/earnings_and_performance/presentation/screens/earnings_screen.dart';
import 'package:courier_app/features/home_view/presentations/screens/home_screen.dart';
import 'package:courier_app/features/packages_screen/data/repos/package_repo_impl.dart';
import 'package:courier_app/features/packages_screen/presentation/screens/package_screen.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/enums/state_status.dart';
import '../../../../profile/presentation/main_profile/presentations/screens/profile_view.dart';
import '../../../data/models/bottom_sheet_model.dart';

part 'main_view_state.dart';

class MainViewCubit extends Cubit<MainViewState> {
  MainViewCubit() : super(MainViewState.initial()) {
    setInitialTab(0);
  }

  static MainViewCubit get(context) => BlocProvider.of(context);
  // setUserData(UserEntity user) {
  //   emit(state.copyWith(user: user, status: StateStatus.success));
  // }

  // screen list
  List<Widget> get screens {
    final authRepo = sl<AuthRepo>();
    final user = authRepo.getCurrentUser();
    final userId = user?.userId;
    return [
      HomeScreen(
        courierId: userId!,
        packageRepo: PackageRepoImpl(),
        earningsRepo: EarningsRepositoryImpl(),
      ),
      PackageScreen(courierId: userId, packageRepo: PackageRepoImpl()),
      SizedBox(),
      const EarningsScreen(),
      const ProfileView(),
    ];
  }

  // bottom sheet taps list
  List<BottomSheetModel> get tabs => [
    BottomSheetModel(icon: Assets.iconsHome, label: 'navigation.home'.tr()),
    BottomSheetModel(
      icon: Assets.iconsPackages,
      label: 'navigation.packages'.tr(),
    ),
    BottomSheetModel(icon: Assets.iconsOrders, label: 'navigation.orders'.tr()),
    BottomSheetModel(
      icon: Assets.iconsEarnings,
      label: 'navigation.earnings'.tr(),
    ),
    BottomSheetModel(
      icon: Assets.iconsProfile,
      label: 'navigation.profile'.tr(),
    ),
  ];

  void onTabPressed(int index) {
    if (index != state.selectedTabIndex && index >= 0 && index < 5) {
      emit(
        state.copyWith(selectedTabIndex: index, status: StateStatus.success),
      );
    }
  }

  void setInitialTab(int index) {
    if (index >= 0 && index < 5) {
      emit(
        state.copyWith(selectedTabIndex: index, status: StateStatus.initial),
      );
    }
  }

  bool isTabSelected(int index) => state.selectedTabIndex == index;
}
