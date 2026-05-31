/// Modèle : une diffusion (épisode) d'une émission avec date et durée.
class Diffusion {
  final String id;
  final String titre;
  final DateTime date;
  final String duree;

  Diffusion({
    required this.id,
    required this.titre,
    required this.date,
    required this.duree,
  });

  /// Retourne la date au format JJ/MM/AAAA pour l'affichage.
  String getFormattedDate() {
    return '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}
