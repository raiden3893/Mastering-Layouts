import 'package:flutter/material.dart';
import 'package:appmaster/profile_fixed_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
      ),
      home:
          const ProfileFixedScreen(), // Aquí es donde se inicia la pantalla de perfil
    );
  }
}
