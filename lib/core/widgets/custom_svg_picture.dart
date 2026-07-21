import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tasky/core/theme/theme_controller.dart';

class CustomSvgPicture extends StatelessWidget {
  const CustomSvgPicture({
    super.key,
    required this.Path,
    this.withColorFilter = true,
    this.height,
    this.width,
  });
  final String Path;
  final bool withColorFilter;
  final double? height;
  final double? width;

  const CustomSvgPicture.withOutColor({
    super.key,
    required this.Path,
    this.height,
    this.width,
  }) : withColorFilter = false;

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      Path,
      height: height,
      width: width,
      colorFilter: withColorFilter
          ? ColorFilter.mode(
              ThemeController.isDark() ? Color(0xffFFFCFC) : Color(0xff161F1B),
              BlendMode.srcIn,
            )
          : null,
    );
  }
}
