import 'package:courier_app/core/helpers/base_extensions/context/navigation.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../../core/di/services_locator.dart';
import '../../../../../../core/enums/state_status.dart';
import '../../../../../../core/enums/user_type.dart';
import '../../../../../../core/enums/vehicle_type.dart';
import '../../../../../../core/routing/routes.dart';
import '../../../../../../core/widgets/custom_snakbar.dart';
import '../../../../data/models/sign_up_params.dart';
import '../../../../data/repos/auth_repo.dart';
import '../../widgets/pages/sign_up_personal_docs.dart';
import '../../widgets/pages/sign_up_personal_info.dart';
import '../../widgets/pages/sign_up_vehicle_docs.dart';
part 'sign_up_state.dart';

class SignUpCubit extends Cubit<SignUpState> {
  SignUpCubit() : super(SignUpState.initial());

  static SignUpCubit get(context) => BlocProvider.of(context);

  final TextEditingController usernameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController palateNumberController = TextEditingController();
  final TextEditingController nationalIdController = TextEditingController();
  final TextEditingController vehicleNumberController = TextEditingController();
  final TextEditingController licenseNumberController = TextEditingController();

  final GlobalKey<FormState> personalInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> vehicleDocsFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> personalDocsFormKey = GlobalKey<FormState>();

  late PageController pageController = PageController(initialPage: 0);

  final _authRepo = sl<AuthRepo>();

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
    if (state.currentPage < signUpPages.length) {
      if (state.currentPage == 0) {
        if (!personalInfoFormKey.currentState!.validate()) return;
        changePage(1);
      } else if (state.currentPage == 1) {
        if (!vehicleDocsFormKey.currentState!.validate()) return;
        if (state.vehicleType == null) {
          return showErrorSnackBar(context, 'Please select vehicle type');
        }
        changePage(2);
      } else if (state.currentPage == 2) {
        if (!personalDocsFormKey.currentState!.validate()) return;
        if (!state.isAcceptTerms) {
          return showErrorSnackBar(
            context,
            'Please accept terms and conditions',
          );
        }
        signUp(context);
      }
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

  void setVehicleType(VehicleType vehicleType) {
    emit(state.copyWith(vehicleType: vehicleType));
  }

  void toggleAcceptTerms() {
    emit(state.copyWith(isAcceptTerms: !state.isAcceptTerms));
  }

  SignUpParams signUpParams() {
    return SignUpParams(
      username: usernameController.text,
      email: emailController.text,
      password: passwordController.text,
      phone: phoneController.text,
      imageUrl: 'imageUrl',
      role: UserType.courier,
      nationalID: nationalIdController.text,
      nationalIDImageUrl: 'nationalIDImageUrl',
      vehicleType: state.vehicleType!,
      vehicleNumber: 'vehicleNumber',
      licenseNumber: licenseNumberController.text,
      licenseImageUrl: 'licenseImageUrl',
    );
  }

  Future<void> signUp(BuildContext context) async {
    emit(state.copyWith(status: StateStatus.loading));
    final result = await _authRepo.signUp(params: signUpParams());
    result.fold(
      (l) {
        emit(state.copyWith(status: StateStatus.failure));
        showErrorSnackBar(context, l.message);
      },
      (r) {
        context.pushNamedAndRemoveUntil(
          Routes.mainView,
          predicate: (_) => false,
        );
        showSuccessSnackBar(context, 'Account created successfully');
        emit(state.copyWith(status: StateStatus.success));
      },
    );
  }
}
