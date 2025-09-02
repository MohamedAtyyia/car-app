import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _kThemePrefKey = 'isDarkMode';

class ThemeController extends GetxController {
  final SharedPreferences _prefs;

  final RxBool isDarkMode = false.obs;

  ThemeController(this._prefs) {
    final saved = _prefs.getBool(_kThemePrefKey) ?? false;
    isDarkMode.value = saved;
  }

  void toggleTheme() {
    isDarkMode.value = !isDarkMode.value;
    _prefs.setBool(_kThemePrefKey, isDarkMode.value);
    _applyTheme();
  }

  void setDark(bool dark) {
    isDarkMode.value = dark;
    _prefs.setBool(_kThemePrefKey, dark);
    _applyTheme();
  }

  void _applyTheme() {
    final mode = isDarkMode.value ? ThemeMode.dark : ThemeMode.light;
    Get.changeThemeMode(mode);
  }
}
