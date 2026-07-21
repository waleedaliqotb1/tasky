import 'package:flutter/material.dart';
import 'package:tasky/widgets/app_color.dart';

class CustomCheckBox extends StatelessWidget {
  CustomCheckBox({super.key, required this.value, required this.onChanged});
  final bool value;
  final Function(bool) onChanged;
  @override
  Widget build(BuildContext context) {
    return Checkbox(
      value: value,
      onChanged: (value) {
        if (value != null) {
          onChanged(value);
        }
      },

      activeColor: AppColor.primary,
    );
  }
}
