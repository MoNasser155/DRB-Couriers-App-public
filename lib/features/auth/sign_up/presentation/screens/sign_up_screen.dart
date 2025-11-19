import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/di/services_locator.dart';
import '../cubits/cubit/sign_up_cubit.dart';
import '../widgets/sign_up_body.dart';
import '../widgets/sign_up_bottom_sheet.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<SignUpCubit>(),
      child: Scaffold(
        // appBar: AppBar(toolbarHeight: 0),
        bottomSheet: SignUpBottomSheet(),
        body: SignUpBody(),
      ),
    );
  }
}
