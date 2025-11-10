
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/enums/state_status.dart';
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
  List<Widget> get screens => [
   
  ];


  // bottom sheet taps list 
  List<BottomSheetModel> get tabs => [
    // BottomSheetModel(icon: AppIcons.home, label: LocaleKeys.home),
    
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
