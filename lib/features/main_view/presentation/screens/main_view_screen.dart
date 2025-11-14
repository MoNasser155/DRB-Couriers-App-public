import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/di/services_locator.dart';
import '../cubits/cubit/main_view_cubit.dart';
import '../widgets/main_view_body.dart';
import '../widgets/main_view_bottom_sheet.dart';

class MainViewScreen extends StatelessWidget {
  const MainViewScreen({super.key, this.index = 0});
  final int index;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<MainViewCubit>(),
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        key: ValueKey(context.locale.toString()),
        appBar: AppBar(toolbarHeight: 0),
        bottomSheet: MainViewBottomSheet(),
        body: MainViewBody(),
      ),
    );
  }
}
