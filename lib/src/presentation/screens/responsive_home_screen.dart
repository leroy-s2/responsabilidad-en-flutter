import 'package:flutter/material.dart';
import '../widgets/mobile_layout.dart';
import '../widgets/tablet_layout.dart';

class ResponsiveHomeScreen extends StatelessWidget {
  const ResponsiveHomeScreen({super.key});

  // Definimos un "breakpoint" (punto de quiebre)
  // Menos de 600px de ancho = móvil
  // Más de 600px de ancho = tablet
  static const double kTabletBreakpoint = 600.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('RESPONSIVE FRAMEWORK'),
        elevation: 1,
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          // Comprobamos el ancho máximo disponible
          if (constraints.maxWidth < kTabletBreakpoint) {
            // Es una pantalla pequeña: usamos el layout móvil
            return const MobileLayout();
          } else {
            // Es una pantalla grande: usamos el layout de tablet
            return const TabletLayout();
          }
        },
      ),
    );
  }
}