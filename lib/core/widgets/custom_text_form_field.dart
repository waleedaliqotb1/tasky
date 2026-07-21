import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.controller,
    this.maxLine = 1,
    this.validMessage,
    this.hintText,
    required this.isValidator,
  });
  final TextEditingController controller;
  final int? maxLine;
  final String? validMessage;
  final String? hintText;
  final bool isValidator;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLine,
      controller: controller,

      validator: isValidator
          ? (value) {
              if (value == null || value.trim().isEmpty) {
                return validMessage;
              } else {
                return null;
              }
            }
          : null,
      style: Theme.of(context).textTheme.labelMedium,
      decoration: InputDecoration(hintText: hintText),
    );
  }
}
