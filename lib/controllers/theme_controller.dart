import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController extends ChangeNotifier {

  bool _isDark = false;

  bool get isDark => _isDark;

  ThemeMode get themeMode =>
      _isDark ? ThemeMode.dark : ThemeMode.light;

  ThemeController() {
    loadTheme();
  }

  void toggleTheme() {

    _isDark = !_isDark;

    saveTheme();

    notifyListeners();

  }

  Future loadTheme() async {

    final prefs = await SharedPreferences.getInstance();

    _isDark = prefs.getBool("darkMode") ?? false;

    notifyListeners();

  }

  Future saveTheme() async {

    final prefs = await SharedPreferences.getInstance();

    prefs.setBool("darkMode", _isDark);

  }

}