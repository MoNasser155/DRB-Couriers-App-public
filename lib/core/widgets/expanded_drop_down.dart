import 'package:courier_app/core/constants/app_values.dart';
import 'package:courier_app/core/helpers/base_extensions/context/size_extension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theming/app_colors.dart';
import '../theming/app_text_styles.dart';

class ExpandedDropdown<T> extends StatelessWidget {
  final String hint;
  final List<T> items;
  final T? selectedValue;
  final String Function(T) itemLabelBuilder;
  final ValueChanged<T?>? onChanged;
  final bool isEnabled;
  final int? maxLines;

  const ExpandedDropdown({
    super.key,
    required this.hint,
    required this.items,
    required this.itemLabelBuilder,
    this.selectedValue,
    this.onChanged,
    this.isEnabled = true,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return ButtonTheme(
      alignedDropdown: true,
      layoutBehavior: ButtonBarLayoutBehavior.constrained,
      child: DropdownButtonFormField<T>(
        decoration: InputDecoration(
          contentPadding: EdgeInsets.symmetric(
            horizontal: AppSpacing.h16,
            vertical: AppPadding.p12,
          ),
          filled: false,

          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
            borderSide: BorderSide(color: AppColors.grey400),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
            borderSide: BorderSide(color: AppColors.primaryColor),
          ),

          hintText: hint,
          labelStyle: AppTextStyles.avenir14Regular,
          border: OutlineInputBorder(
            borderSide: BorderSide(color: AppColors.grey400),
            borderRadius: BorderRadius.circular(AppRadius.kRadius4),
          ),
        ),

        dropdownColor: AppColors.darkScaffoldBackgroundColor,
        menuMaxHeight: context.height / 2,
        isExpanded: true,
        elevation: 8,
        borderRadius: BorderRadius.circular(12),
        padding: EdgeInsets.zero,
        icon: Transform.rotate(
          angle: 3.14 * 1.5,
          child: const Icon(
            Icons.arrow_back_ios_new_outlined,
            color: AppColors.primaryColor,
          ),
        ),
        initialValue: selectedValue,

        items:
            items.map((item) {
              return DropdownMenuItem<T>(
                value: item,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: Text(
                    itemLabelBuilder(item),
                    maxLines: maxLines,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              );
            }).toList(),
        onChanged: isEnabled ? onChanged : null,

        hint: Text(hint, style: AppTextStyles.avenir14Regular),
      ),
    );
  }
}
