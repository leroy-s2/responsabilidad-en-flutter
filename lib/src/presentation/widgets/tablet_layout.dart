import 'package:flutter/material.dart';
import 'responsive_content.dart';

class TabletLayout extends StatelessWidget {
  const TabletLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        child: Padding(
          // Más padding en los lados para tablet
          padding: const EdgeInsets.symmetric(horizontal: 48.0, vertical: 24.0),
          child: ConstrainedBox(
            // Limitamos el ancho del contenido para que no sea excesivo
            constraints: const BoxConstraints(maxWidth: 600),
            child: const ResponsiveContent(),
          ),
        ),
      ),
    );
  }
}