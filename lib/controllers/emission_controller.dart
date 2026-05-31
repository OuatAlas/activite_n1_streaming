import 'package:activite_numero1_streaming/models/diffusion.dart';
import 'package:activite_numero1_streaming/models/diffusion_service.dart';
import 'package:activite_numero1_streaming/models/emission.dart';

/// Contrôleur MVC : gère les émissions et délègue la génération des diffusions au modèle.
/// Aucun import Flutter (pas de widgets, pas de Navigator).
class EmissionController {
  List<Emission> _emissions = [];

  /// Charge les données simulées des émissions (mock).
  void loadEmissions() {
    _emissions = [
      Emission(
        id: '1',
        nom: 'Documentaires',
        chaineRadio: 'Radio 4',
        imagePath: 'assets/images/paint_hands.jpg',
        diffusions: _mockDiffusions(),
      ),
      Emission(
        id: '2',
        nom: 'Tendances Mode',
        chaineRadio: 'Radio 3',
        imagePath: 'assets/images/fashion.jpg',
        diffusions: _mockDiffusions(),
      ),
      Emission(
        id: '3',
        nom: 'Enquêtes Criminelles',
        chaineRadio: 'Radio 2',
        imagePath: 'assets/images/crime_scene.jpg',
        diffusions: _mockDiffusions(),
      ),
      Emission(
        id: '4',
        nom: 'Match de Foot',
        chaineRadio: 'Radio 5',
        imagePath: 'assets/images/soccer.jpg',
        diffusions: _mockDiffusions(),
      ),
      Emission(
        id: '5',
        nom: 'Streaming Météo',
        chaineRadio: 'Radio 1',
        imagePath: 'assets/images/weather.jpg',
        diffusions: _mockDiffusions(),
      ),
      Emission(
        id: '6',
        nom: 'Que des news',
        chaineRadio: 'Radio 4',
        imagePath: 'assets/images/news.jpg',
        diffusions: _mockDiffusions(),
      ),
    ];
  }

  /// Retourne la liste des émissions (charge si nécessaire).
  List<Emission> getEmissions() {
    if (_emissions.isEmpty) {
      loadEmissions();
    }
    return List.unmodifiable(_emissions);
  }

  /// Retourne l'émission sélectionnée par son id (pour la navigation côté vue).
  Emission? onEmissionSelected(String id) {
    try {
      return _emissions.firstWhere((emission) => emission.id == id);
    } catch (_) {
      return null;
    }
  }

  /// Diffusions aléatoires pour l'écran de détail (logique métier, pas dans la vue).
  List<Diffusion> generateDiffusions({int count = 5}) {
    return DiffusionService.generateRandomDiffusions(count: count);
  }

  /// Données de démonstration pour les diffusions stockées sur l'émission.
  List<Diffusion> _mockDiffusions() {
    return [
      Diffusion(
        id: 'd1',
        titre: 'Diffusion 1',
        date: DateTime(2023, 9, 28),
        duree: '45 min',
      ),
      Diffusion(
        id: 'd2',
        titre: 'Diffusion 2',
        date: DateTime(2023, 6, 4),
        duree: '60 min',
      ),
      Diffusion(
        id: 'd3',
        titre: 'Diffusion 3',
        date: DateTime(2023, 2, 2),
        duree: '30 min',
      ),
    ];
  }
}
