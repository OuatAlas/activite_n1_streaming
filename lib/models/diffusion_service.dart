import 'dart:math';

import 'package:activite_numero1_streaming/models/diffusion.dart';

/// Modèle / service métier : génère des diffusions aléatoires (sans widget Flutter).
class DiffusionService {
  static final Random _random = Random();

  static final List<String> _titres = [
    'Diffusion 1',
    'Diffusion 2',
    'Diffusion 3',
    'Diffusion 4',
    'Diffusion 5',
  ];

  /// Crée [count] diffusions avec titre, date et durée aléatoires.
  static List<Diffusion> generateRandomDiffusions({int count = 5}) {
    final List<Diffusion> diffusions = [];

    for (int i = 0; i < count; i++) {
      final randomDays = _random.nextInt(365);
      final randomDate = DateTime.now().subtract(Duration(days: randomDays));
      final randomTitle = _titres[_random.nextInt(_titres.length)];

      diffusions.add(
        Diffusion(
          id: 'diffusion_$i',
          titre: randomTitle,
          date: randomDate,
          duree: '${_random.nextInt(120) + 30} min',
        ),
      );
    }

    // Tri par date la plus récente en premier.
    diffusions.sort((a, b) => b.date.compareTo(a.date));
    return diffusions;
  }
}
