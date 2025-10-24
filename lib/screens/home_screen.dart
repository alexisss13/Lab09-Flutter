// lib/screens/home_screen.dart

import 'package:fl_componentes/providers/theme_provider.dart'; // 1. Importa el provider
import 'package:fl_componentes/router/app_routes.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart'; // 2. Importa el paquete

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // 3. Obtén la instancia del provider
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Componentes en Flutter',
          style: TextStyle(color: Colors.white),
        ),
        elevation: 1,

        // 4. Añadimos la sección de "actions" para el botón
        actions: [
          IconButton(
            // Cambiamos el icono según el tema actual
            icon: Icon(
              themeProvider.isDarkMode
                  ? Icons.light_mode_outlined
                  : Icons.dark_mode_outlined,
            ),
            onPressed: () {
              // 5. Llamamos a la función para cambiar el tema
              // (usa listen: false dentro de un onPressed)
              final themeNotifier = Provider.of<ThemeProvider>(
                context,
                listen: false,
              );
              themeNotifier.toggleTheme();
            },
          ),
        ],
      ),
      body: ListView.separated(
        //... (el resto de tu código de ListView)
        itemBuilder: (context, index) => ListTile(
          leading: Icon(AppRoutes.menuOptions[index].icon),
          title: Text(AppRoutes.menuOptions[index].name),
          trailing: Icon(Icons.add_circle_outline_rounded),
          onTap: () {
            Navigator.pushNamed(context, AppRoutes.menuOptions[index].route);
          },
        ),
        separatorBuilder: (context, index) => Divider(),
        itemCount: AppRoutes.menuOptions.length,
      ),
    );
  }
}
