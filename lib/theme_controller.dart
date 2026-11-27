import 'package:flutter/material.dart';
import 'home_screen.dart';

class ThemeController {
  static final ValueNotifier<ThemeMode> themeMode =
  ValueNotifier<ThemeMode>(
    ThemeMode.light,
  );

  static bool get isDark =>
      themeMode.value == ThemeMode.dark;

  static void toggleTheme() {
    themeMode.value =
    isDark
        ? ThemeMode.light
        : ThemeMode.dark;
    HomeScreen.themeMode.value = themeMode.value;
  }
}
