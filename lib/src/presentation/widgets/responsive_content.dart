import 'package:flutter/material.dart';

class ResponsiveContent extends StatelessWidget {
  const ResponsiveContent({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Imagen (bot.jpg) con logo de Flutter encima
        Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/bot.jpg',
                width: 120,
                height: 120,
                fit: BoxFit.cover,
              ),
            ),
            const FlutterLogo(size: 50),
          ],
        ),
        const SizedBox(height: 32),

        // Título
        Text(
          'Interfas responsiba',
          style: textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 16),

        // Descripción
        Text(
          'Esta interfaz está diseñada para adaptarse y escalar correctamente en diferentes tamaños y orientaciones de pantalla.',
          textAlign: TextAlign.center,
          style: textTheme.titleMedium,
        ),
        const SizedBox(height: 32),

        // Botón
        ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue.shade700,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
            textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          child: const Text('Comenzar'),
        ),
      ],
    );
  }
}