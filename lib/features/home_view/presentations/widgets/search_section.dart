import 'package:courier_app/core/theming/app_colors.dart';
import 'package:courier_app/core/theming/app_text_styles.dart';
import 'package:courier_app/features/home_view/presentations/widgets/custome_search_text_field.dart';
import 'package:flutter/material.dart';

class SearchSection extends StatelessWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Would you like to specify direction for deliveries?',
          style: AppTextStyles.ttNorms12Regular.copyWith(
            color: AppColors.white,
          ),
        ),
        CustomeSearchTextField(hintText: 'Where to?'),
      ],
    );
  }
}
