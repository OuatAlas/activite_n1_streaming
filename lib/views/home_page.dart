import 'package:activite_numero1_streaming/controllers/emission_controller.dart';
import 'package:activite_numero1_streaming/models/emission.dart';
import 'package:activite_numero1_streaming/views/detail_page.dart';
import 'package:activite_numero1_streaming/widgets/grille_emissions.dart';
import 'package:flutter/material.dart';

/// Vue : page d'accueil avec AppBar amber, grille d'émissions et barre de navigation.
class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({super.key, required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Barre supérieure conforme à l'énoncé (couleur amber).
      appBar: AppBar(
        title: const Text('Vos émissions en streaming'),
        backgroundColor: Colors.amber,
        leading: IconButton(
          icon: const Icon(Icons.search),
          onPressed: () {},
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {},
          ),
        ],
      ),
      // Corps : grille réactive (pleine largeur, défilement géré par ResponsiveGridList).
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GrilleEmissions(
          emissions: widget.controller.getEmissions(),
          onEmissionTap: (Emission emission) {
            // Tag Hero commun entre la carte et la page détail.
            final tagStream = 'emission_${emission.id}';
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => DetailPage(
                  emission: emission,
                  controller: widget.controller,
                  tagStream: tagStream,
                ),
              ),
            );
          },
        ),
      ),
      // Barre inférieure (affichage seul) : affichage uniquement (pas de navigation entre onglets).
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Accueil',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: 'Recherche',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
