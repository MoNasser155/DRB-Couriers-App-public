import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../cubits/cubit/sign_up_cubit.dart';

class SignUpInfoSection extends StatelessWidget {
  const SignUpInfoSection({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignUpCubit, SignUpState>(
      buildWhen:
          (previous, current) => previous.currentPage != current.currentPage,
      builder: (context, state) {
        final cubit = context.read<SignUpCubit>();
        return Expanded(
          child: PageView(
            controller: cubit.pageController,
            onPageChanged: cubit.onPageChanged,
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            children: cubit.signUpPages,
          ),
        );
      },
    );
  }
}
