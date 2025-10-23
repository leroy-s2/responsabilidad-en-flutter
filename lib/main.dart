import 'package:flutter/material.dart';
import 'src/presentation/screens/responsive_home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Responsive App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        // Usamos un color base azul como en tu imagen
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      // Nuestra pantalla de inicio responsiva
      home: const ResponsiveHomeScreen(),
    );
  }
}