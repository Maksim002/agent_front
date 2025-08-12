import 'package:flutter/material.dart';
import 'package:mask_text_input_formatter/mask_text_input_formatter.dart';

class CustomNumberField extends StatelessWidget {
  final TextEditingController controller;
  final FocusNode focusNode;
  final FocusNode? nextFocusNode;
  final String hintText;
  final String? mask;

  const CustomNumberField({
    super.key,
    required this.controller,
    required this.focusNode,
    this.nextFocusNode,
    required this.hintText,
    this.mask,
  });

  @override
  Widget build(BuildContext context) {
    final maskFormatter = (mask != null && mask!.isNotEmpty)
        ? MaskTextInputFormatter(
      mask: mask,
      filter: { "_": RegExp(r'\d') },
      type: MaskAutoCompletionType.lazy,
    )
        : null;

    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: TextInputType.phone,
      inputFormatters: maskFormatter != null ? [maskFormatter] : [],
      onFieldSubmitted: (value) {
        if (nextFocusNode != null) {
          FocusScope.of(context).requestFocus(nextFocusNode);
        } else {
          focusNode.unfocus();
        }
      },
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: TextStyle(color: Colors.grey.shade400),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.grey),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blue, width: 1),
        ),
      ),
    );
  }
}
