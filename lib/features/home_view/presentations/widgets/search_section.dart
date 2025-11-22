import 'package:courier_app/core/extensions/custom_sizedbox.dart';
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:courier_app/core/routing/routes.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_search_text_field.dart';
import 'package:courier_app/features/packages_screen/presentation/cubits/get_package_by_id/get_package_by_id_cubit.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchSection extends StatelessWidget {
  const SearchSection({super.key, required this.searchController});
  final TextEditingController searchController;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('home.specify_package'.tr(), style: context.textTheme.bodySmall),
        4.h.boxH,
        BlocListener<GetPackageByIdCubit, GetPackageByIdState>(
          listener: (context, state) {
            if (state is GetPackageByIdLoading) {
              CircularProgressIndicator();
            } else if (state is GetPackageByIdSuccess) {
              searchController.clear();
              Navigator.pushNamed(
                context,
                Routes.packageRequestScreen,
                arguments: state.package,
              );
            } else if (state is GetPackageByIdFailure) {
              Center(child: Text('home.no_requests'.tr()));
            }
          },
          child: CustomeSearchTextField(
            controller: searchController,
            onSubmitted: (value) {
              FocusScope.of(context).unfocus();

              if (value.trim().isEmpty) return;

              context.read<GetPackageByIdCubit>().getPackageByTrackingId(value);
            },
            hintText: 'home.search_placeholder'.tr(),
          ),
        ),
      ],
    );
  }
}
