// lib/providers/theme_provider.dart
import 'package:flutter/material.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeMode currentTheme = ThemeMode.light;

  bool get isDarkMode => currentTheme == ThemeMode.dark;

  void toggleTheme() {
    // Si está en modo oscuro, cámbialo a claro. Si no, a oscuro.
    currentTheme = isDarkMode ? ThemeMode.light : ThemeMode.dark;

    // Notifica a todos los widgets que están "escuchando" para que se redibujen
    notifyListeners();
  }
}
