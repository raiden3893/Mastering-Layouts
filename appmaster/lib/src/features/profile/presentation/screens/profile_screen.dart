import 'package:flutter/material.dart';
import 'package:appmaster/src/features/profile/presentation/screens/profile_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueGrey, // Fondo para destacar la tarjeta
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: true,
      ),
      body: const Center(
        child: ProfileCard(), // Ahora estamos usando ProfileCard
      ),
    );
  }
}
