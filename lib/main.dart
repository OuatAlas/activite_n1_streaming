// Point d'entrée de l'application — assemble le contrôleur et la page d'accueil (MVC).
import 'package:activite_numero1_streaming/controllers/emission_controller.dart';
import 'package:activite_numero1_streaming/views/home_page.dart';
import 'package:flutter/material.dart';

/// Lance l'application Flutter.
void main() {
  runApp(const MyApplication());
}

/// Widget racine : configure MaterialApp et injecte le contrôleur dans la vue.
class MyApplication extends StatelessWidget {
  const MyApplication({super.key});

  @override
  Widget build(BuildContext context) {
    // Contrôleur : charge les émissions mockées (couche Contrôleur).
    final EmissionController controller = EmissionController();
    controller.loadEmissions();

    return MaterialApp(
      title: 'Vos émissions en streaming',
      home: HomePage(controller: controller),
    );
  }
}
