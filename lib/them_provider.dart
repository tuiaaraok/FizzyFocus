import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

class ThemeProvider extends ChangeNotifier {
  // Инициализация Hive box
  Box? settingsBox;

  // Используем late для отложенной инициализации переменной
  late bool _isDarkMode;

  ThemeProvider(this.settingsBox) {
    // Загружаем значение из Hive
    _isDarkMode = settingsBox?.get('isDarkMode', defaultValue: false) ?? false;
  }

  bool get isDarkMode => _isDarkMode;

  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    settingsBox?.put('isDarkMode', _isDarkMode); // Сохраняем значение в Hive
    notifyListeners();
  }

  Color get backgroundColor =>
      _isDarkMode ? Color(0xFF4A210A) : const Color(0xFFF8DBCB);

  Color get iconColor => _isDarkMode ? Colors.white : Colors.black;

  Color get containerColor => _isDarkMode ? Colors.black : Colors.white;
  Color get textContainerColor => _isDarkMode ? Colors.black : Colors.white;
  Color get titleColor => _isDarkMode ? Colors.white : Colors.black;
  Color get switchLightColor =>
      _isDarkMode ? const Color.fromARGB(255, 189, 189, 189) : Colors.black;
  Color get orangeColor =>
      _isDarkMode ? const Color(0xFFEF761B) : Color(0xFFF18533);
  Color get yellowColor =>
      _isDarkMode ? const Color(0xFFFFCF75) : Color(0xFFFFCE75);
  Color get blueColor =>
      _isDarkMode ? const Color(0xFF114365) : Color(0xFFB0D8F2);
  Color get redColor =>
      _isDarkMode ? const Color(0xFFF13333) : Color(0xFFEF1B1B);
}
