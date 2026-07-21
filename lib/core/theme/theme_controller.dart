import 'package:flutter/material.dart';
import 'package:tasky/core/services/prefrances_maneger.dart';

class ThemeController {
  static final ValueNotifier<ThemeMode> themeNotifier = ValueNotifier(
    ThemeMode.dark,
  );
  init() {
    bool result = PrefrancesManeger().getBool("theme") ?? true;
    themeNotifier.value = result ? ThemeMode.dark : ThemeMode.light;
  }

  static toggleTheme() async {
    if (themeNotifier.value == ThemeMode.dark) {
      themeNotifier.value = ThemeMode.light;
      await PrefrancesManeger().setBool('theme', false);
    } else {
      themeNotifier.value = ThemeMode.dark;
      await PrefrancesManeger().setBool('theme', true);
    }
  }

  static isDark() => themeNotifier.value == ThemeMode.dark;
}
