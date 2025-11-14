import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/enums/state_status.dart';
import '../../../../../../core/routing/routes.dart';
import '../../widgets/pages/sign_up_personal_docs.dart';
import '../../widgets/pages/sign_up_personal_info.dart';
import '../../widgets/pages/sign_up_vehicle_docs.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpState.initial());

  static SignUpCubit get(context) => BlocProvider.of(context);

  late PageController pageController = PageController(initialPage: 0);

  List<Widget> signUpPages = [
    SignUpPersonalInfo(),
    SignUpVehicleDocs(),
    SignUpPersonalDocs(),
  ];

  void changePage(int index) {
    if (index < 0 || index >= signUpPages.length) return;
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.bounceInOut,
    );
    emit(state.copyWith(currentPage: index));
  }

  void nextPage(BuildContext context) {
    if (state.currentPage < signUpPages.length - 1) {
      changePage(state.currentPage + 1);
    } else {
      context.pushNamedAndRemoveUntil(Routes.mainView, predicate: (_) => false);
    }
  }

  void previousPage() {
    if (state.currentPage > 0) {
      changePage(state.currentPage - 1);
    }
  }

  void onPageChanged(int index) {
    emit(state.copyWith(currentPage: index));
  }
}
