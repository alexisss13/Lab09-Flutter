// lib/main.dart

import 'package:fl_componentes/providers/theme_provider.dart';

import 'package:fl_componentes/router/app_routes.dart';
import 'package:fl_componentes/themes/app_theme.dart';
import 'package:flutter/material.dart';
// LÍNEA CORREGIDA:
import 'package:provider/provider.dart';

void main() {
  // Envolvemos la app con el ChangeNotifierProvider
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child:
          const MainApp(), // Cambiamos MyApp por MainApp (o como quieras llamarlo)
    ),
  );
}

// Creamos un widget separado para que el 'context'
// que usemos para 'Provider.of' esté DEBAJO del provider
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Ahora leemos el provider aquí
    final themeProvider = Provider.of<ThemeProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Material App',
      initialRoute: AppRoutes.initialRoute,
      routes: AppRoutes.getAppRoutes(),
      onGenerateRoute: AppRoutes.onGenerateRoute,

      theme: AppTheme.myTheme,
      darkTheme: AppTheme.myThemeDark,

      // Usamos el valor del provider
      themeMode: themeProvider.currentTheme,
    );
  }
}
