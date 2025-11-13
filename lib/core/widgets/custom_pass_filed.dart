import 'package:flutter/material.dart';
import 'custom_text_field.dart';

class PassFieldWithLabel extends StatefulWidget {
  const PassFieldWithLabel({
    super.key,
    required this.label,
    this.hint,
    this.validate,
    this.controller,
    this.removeInit = false,
  });
  final String label;
  final String? hint;
  final String? Function(String?)? validate;
  final TextEditingController? controller;
  final bool removeInit;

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
      suffix: IconButton(
        onPressed: () {
          setState(() {
            hidden = !hidden;
          });
        },
        icon:
            hidden
                ? Icon(Icons.visibility_outlined, color: Colors.grey)
                : Icon(Icons.visibility_off_outlined, color: Colors.grey),
      ),
    );
  }
}
