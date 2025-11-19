import 'package:courier_app/core/helpers/base_extensions/context/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'custom_text_field.dart';

class PassFieldWithLabel extends StatefulWidget {
  const PassFieldWithLabel({
    super.key,
    this.hint,
    this.validate,
    this.controller,
    this.removeInit = false,
    this.enabeledBorder,
    this.iconColor,
  });

  final String? hint;
  final String? Function(String?)? validate;
  final TextEditingController? controller;
  final bool removeInit;
  final Color? enabeledBorder;
  final Color? iconColor;

  @override
  State<PassFieldWithLabel> createState() => _PassFieldWithLabelState();
}

class _PassFieldWithLabelState extends State<PassFieldWithLabel> {
  bool hidden = true;

  @override
  Widget build(BuildContext context) {
    return CustomTextField(
      hint: widget.hint,
      initial: widget.removeInit ? widget.hint : null,
      controller: widget.controller,
      maxlines: 1,
      validate: widget.validate,
      isHidden: hidden,
      inputType: TextInputType.visiblePassword,
      enabeledBorder: widget.enabeledBorder,
      suffix: IconButton(
        onPressed: () {
          setState(() {
            hidden = !hidden;
          });
        },
        icon: Icon(
          hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined,
          color:
              widget.iconColor ??
              context.colorScheme.secondaryFixed, // Colors.grey,
        ),
      ),
    );
  }
}
