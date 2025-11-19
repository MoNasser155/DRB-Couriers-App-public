import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';

import 'package:flutter/material.dart';

import '../../../../core/helpers/helper_methods/spacing.dart';
import 'custome_search_text_field.dart';

class SearchSection extends StatelessWidget {
  const SearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Would you like to specify direction for deliveries?',
          style: context.textTheme.bodySmall,
        ),
        verticalSpace(4),
        CustomeSearchTextField(hintText: 'Where to?'),
      ],
    );
  }
}
