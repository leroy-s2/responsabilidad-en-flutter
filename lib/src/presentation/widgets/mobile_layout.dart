import 'package:flutter/material.dart';
import 'responsive_content.dart';

class MobileLayout extends StatelessWidget {
  const MobileLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      // Menos padding en los lados para móvil
      padding: EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
      // SingleChildScrollView evita que el contenido se corte si la pantalla es muy baja
      child: SingleChildScrollView(
        child: ResponsiveContent(),
      ),
    );
  }
}