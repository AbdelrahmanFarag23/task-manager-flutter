import 'package:flutter/material.dart';

// مزود لإدارة ثيم التطبيق (ليلي/نهاري)
// Provider for managing app theme (Dark/Light)
class ThemeProvider with ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.system; // الوضع الافتراضي يتبع النظام

  ThemeMode get themeMode => _themeMode;

  bool get isDarkMode => _themeMode == ThemeMode.dark;

  // دالة لتبديل الثيم
  // Function to toggle theme
  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    notifyListeners(); // إعلام الواجهة بتحديث الثيم
  }
}
