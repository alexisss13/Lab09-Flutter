import 'package:flutter/material.dart';

class AppTheme {
  static const Color primary = Colors.red;
  static const Color textosBlancos = Colors.white;

  static final ThemeData myTheme = ThemeData(
    // 1. Añadido para decirle a Flutter que es un tema claro
    brightness: Brightness.light,

    scaffoldBackgroundColor: Colors.white,
    primaryColor: primary,
    appBarTheme: AppBarTheme(backgroundColor: Colors.deepOrange, elevation: 2),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: primary),
    ),
    iconTheme: IconThemeData(
      color: primary, // Iconos (como los del ListTile) serán rojos
    ),
  );

  static final ThemeData myThemeDark = ThemeData(
    // 2. Añadido para decirle a Flutter que es un tema oscuro
    brightness: Brightness.dark,

    scaffoldBackgroundColor: Colors.blueGrey,
    primaryColor: primary,
    appBarTheme: AppBarTheme(backgroundColor: Colors.redAccent, elevation: 2),

    // 3. Añadido para que los botones de texto también sean rojos en modo oscuro
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: primary),
    ),

    // 4. Añadido para que los iconos también sean rojos en modo oscuro
    iconTheme: IconThemeData(color: primary),
  );
}
