import 'package:flutter/material.dart';
import 'package:tasky/widgets/custom_text.dart';

class CustomElevatedButton extends StatelessWidget {
  const CustomElevatedButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    required this.width,
    required this.height,
  });

  final String text;
  final Icon? icon;
  final VoidCallback? onPressed;
  final double width, height;

  @override
  Widget build(BuildContext context) {
    final style = ElevatedButton.styleFrom(
      backgroundColor: const Color(0xff15B86C),
      foregroundColor: Colors.white,
      fixedSize: Size(width, height),
    );

    return icon != null
        ? ElevatedButton.icon(
            style: style,
            onPressed: onPressed,
            icon: icon,
            label: CustomText(text: text),
          )
        : ElevatedButton(
            style: style,
            onPressed: onPressed,
            child: CustomText(
              text: text,
              fontsize: 14,
              weight: FontWeight.w500,
            ),
          );
  }
}
