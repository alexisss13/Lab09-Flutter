import 'package:flutter/material.dart';
import 'package:fl_componentes/themes/app_theme.dart';

class CustomCardType2 extends StatelessWidget {
  const CustomCardType2({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 6,
      shadowColor: Colors.red.withOpacity(0.2),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            const ListTile(
              leading: Icon(
                Icons.directions_car_filled,
                color: Colors.grey,
                size: 36,
              ),
              title: Text(
                'Título de la tarjeta',
                style: TextStyle(fontWeight: FontWeight.normal),
              ),
              subtitle: Text(
                'Este es un texto de ejemplo para poder mostrar una mejor disposición del texto en una tarjeta',
              ),
            ),
            // 👇 Aquí agregamos el padding solo a la fila de botones
            Padding(
              padding: const EdgeInsets.only(right: 12, bottom: 8, top: 4),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Espacio entre los botones
                  Padding(
                    padding: const EdgeInsets.only(right: 80),
                    child: TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Procesar',
                        style: TextStyle(color: Colors.red),
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Cancelar',
                      style: TextStyle(color: Colors.red),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
