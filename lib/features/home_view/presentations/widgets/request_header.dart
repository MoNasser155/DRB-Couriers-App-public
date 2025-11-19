import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/theming/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../main_view/presentation/cubits/cubit/main_view_cubit.dart';

class RequestHeader extends StatelessWidget {
  const RequestHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          'Available requests',
          style: context.textTheme.titleSmall!.copyWith(
            color: context.colorScheme.onPrimary,
          ),
        ),
        GestureDetector(
          onTap: () {
            context.read<MainViewCubit>().setInitialTab(1);
          },
          child: Text(
            "View all",
            style: context.textTheme.bodySmall!.copyWith(
              color: AppColors.primaryColor,
            ),
          ),
        ),
      ],
    );
  }
}
