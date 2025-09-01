import 'package:flutter/material.dart';
import '../services/theme_service.dart';

class ThemeProvider extends ChangeNotifier {
  final ThemeService _themeService = ThemeService();
  
  bool get isDarkMode => _themeService.isDarkMode;
  ThemeData get currentTheme => _themeService.currentTheme;
  ThemeData get lightTheme => _themeService.lightTheme;
  ThemeData get darkTheme => _themeService.darkTheme;
  TextTheme get textTheme => _themeService.textTheme;

  Future<void> toggleTheme() async {
    await _themeService.toggleTheme();
    notifyListeners();
  }

  Future<void> setThemeMode(bool isDark) async {
    await _themeService.setThemeMode(isDark);
    notifyListeners();
  }
}
