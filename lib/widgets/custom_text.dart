import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomText extends StatelessWidget {
  CustomText({
    super.key,
    required this.text,
    this.weight = FontWeight.w400,
    this.color = Colors.white,
    this.fontsize = 16,
    this.isLineThrough = false,
    this.maxLine,
    this.overFlow,
    this.style,
  });
  final String text;
  FontWeight? weight;
  Color? color;
  double? fontsize;
  bool isLineThrough;
  int? maxLine;
  TextOverflow? overFlow;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style:
          style ??
          Theme.of(context).textTheme.bodyMedium?.copyWith(
            fontSize: fontsize,
            fontWeight: weight,
            color: color,
            decoration: isLineThrough
                ? TextDecoration.lineThrough
                : TextDecoration.none,
          ),
      maxLines: maxLine,
      overflow: overFlow,
    );
  }
}
