import 'package:activite_numero1_streaming/controllers/emission_controller.dart';
import 'package:activite_numero1_streaming/models/diffusion.dart';
import 'package:activite_numero1_streaming/models/emission.dart';
import 'package:flutter/material.dart';

/// Vue : page de détail d'une émission (image Hero, infos, liste de diffusions).
class DetailPage extends StatelessWidget {
  final Emission emission;
  final EmissionController controller;
  final String tagStream;

  const DetailPage({
    super.key,
    required this.emission,
    required this.controller,
    required this.tagStream,
  });

  @override
  Widget build(BuildContext context) {
    // Les diffusions aléatoires viennent du contrôleur / modèle, pas de la vue.
    final diffusions = controller.generateDiffusions(count: 5);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // En-tête défilant avec animation Hero sur l'image.
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: tagStream,
                child: Container(
                  color: Colors.grey[300],
                  child: Image.asset(
                    emission.imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.grey[400],
                        child: const Icon(Icons.image, size: 100),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bandeau titre + chaîne radio.
                  Container(
                    padding: const EdgeInsets.all(16.0),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple, Colors.purple.shade700],
                      ),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          emission.nom,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          emission.chaineRadio,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Diffusions récentes',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildDiffusionsList(diffusions),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Construit la liste verticale des diffusions.
  Widget _buildDiffusionsList(List<Diffusion> diffusions) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: diffusions.length,
      itemBuilder: (context, index) {
        final diffusion = diffusions[index];
        return _buildDiffusionItem(diffusion);
      },
    );
  }

  /// Une ligne de diffusion : icône volume, titre, date et durée.
  Widget _buildDiffusionItem(Diffusion diffusion) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8.0),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.volume_up, color: Colors.purple),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    diffusion.titre,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Date : ${diffusion.getFormattedDate()}',
                    style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
            Text(
              diffusion.duree,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
          ],
        ),
      ),
    );
  }
}
