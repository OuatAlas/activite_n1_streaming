import 'diffusion.dart';

/// Modèle : représente une émission de streaming (sans dépendance Flutter).
class Emission {
  /// Identifiant unique de l'émission.
  final String id;

  /// Titre affiché de l'émission.
  final String nom;

  /// Nom de la chaîne radio associée.
  final String chaineRadio;

  /// Chemin de l'image dans le dossier assets (ex. assets/images/news.jpg).
  final String imagePath;

  /// Liste des diffusions liées à cette émission.
  final List<Diffusion> diffusions;

  Emission({
    required this.id,
    required this.nom,
    required this.chaineRadio,
    required this.imagePath,
    required this.diffusions,
  });
}
