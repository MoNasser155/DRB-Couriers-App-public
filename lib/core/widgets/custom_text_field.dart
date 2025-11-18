import 'dart:ui' as ui;
import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../theming/app_colors.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    this.onChange,
    this.hint,
    this.suffix,
    this.isHidden = false,
    this.prefix,
    this.initial,
    this.maxlines,
    this.minlines,
    this.readonly = false,
    this.fillColor,
    this.controller,
    this.validate,
    this.inputType,
    this.action,
    this.borderRadius,
    this.scrollPhysics,
    this.enabeledBorder,
    this.inputFormatters,
    this.textAlign,
    this.maxLength,
  });
  final Function(String)? onChange;
  final TextInputAction? action;
  final String? hint, initial;
  final bool isHidden, readonly;
  final Widget? suffix, prefix;
  final int? maxlines, minlines;
  final Color? fillColor;
  final TextEditingController? controller;
  final String? Function(String?)? validate;
  final TextInputType? inputType;
  final BorderRadius? borderRadius;
  final ScrollPhysics? scrollPhysics;
  final Color? enabeledBorder;
  final List<TextInputFormatter>? inputFormatters;
  final TextAlign? textAlign;
  final int? maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      inputFormatters: inputFormatters,
      scrollPhysics: scrollPhysics ?? const NeverScrollableScrollPhysics(),
      textAlignVertical: TextAlignVertical.center,
      selectionHeightStyle: ui.BoxHeightStyle.max,
      textInputAction: action,
      validator: validate,
      controller: controller,
      initialValue: initial,
      style: context.textTheme.bodyMedium!.copyWith(
        color: context.colorScheme.onPrimary,
      ),
      onChanged: onChange,
      readOnly: readonly,
      maxLines: maxlines,
      minLines: minlines,
      obscureText: isHidden,
      keyboardType: inputType,
      cursorErrorColor: Colors.red,
      cursorColor: AppColors.primaryColor,
      textAlign: textAlign ?? TextAlign.start,
      maxLength: maxLength,
      buildCounter:
          (context, {required currentLength, required isFocused, maxLength}) =>
              null,
      decoration: InputDecoration(
        prefixIcon: prefix,
        suffixIcon: suffix,
        hintText: hint,
        // errorStyle: const TextStyle(color: Colors.red),
        // filled: true,
        // fillColor: fillColor ?? Colors.transparent,
        // border: OutlineInputBorder(
        //   borderRadius: borderRadius ?? BorderRadius.circular(5.r),
        //   borderSide: BorderSide(color: AppColors.grey50),
        // ),
        // prefixIconConstraints: const BoxConstraints(minWidth: 40, maxWidth: 40),
        // prefixIconColor: AppColors.grey200,
        // suffixIconConstraints: const BoxConstraints(
        //   minWidth: 44,
        //   maxWidth: 44,
        //   minHeight: 44,
        //   maxHeight: 44,
        // ),
        // errorBorder: OutlineInputBorder(
        //   borderRadius: borderRadius ?? BorderRadius.circular(5.r),
        //   borderSide: const BorderSide(
        //     style: BorderStyle.solid,
        //     width: 1,
        //     color: Colors.red,
        //   ),
        // ),
        // enabledBorder: OutlineInputBorder(
        //   borderRadius: borderRadius ?? BorderRadius.circular(5.r),
        //   borderSide: BorderSide(
        //     style: BorderStyle.solid,
        //     width: 1,
        //     color: enabeledBorder ?? AppColors.grey400,
        //   ),
        // ),
        // focusedBorder: OutlineInputBorder(
        //   borderRadius: borderRadius ?? BorderRadius.circular(5.r),
        //   borderSide: BorderSide(
        //     style: BorderStyle.solid,
        //     width: 1,
        //     color: AppColors.primaryColor,
        //   ),
        // ),
        // hintStyle: AppTextStyles.avenir14Regular.copyWith(
        //   color: AppColors.grey400,
        // ),
      ),
    );
  }
}
