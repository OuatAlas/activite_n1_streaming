# Application Émissions de Streaming - Architecture MVC

## 📋 Vue d'ensemble

Cette application Flutter affiche une liste d'émissions de streaming avec des détails sur chaque émission. Elle est développée en suivant strictement l'architecture **MVC (Modèle – Vue – Contrôleur)** pour assurer une séparation claire des responsabilités, une meilleure maintenabilité et une évolutivité optimale.

## 🏗️ Architecture MVC

### Structure du projet

```
lib/
├── main.dart                      # Point d'entrée de l'application
├── models/                        # Couche Modèle
│   ├── emission.dart             # Modèle d'émission
│   ├── diffusion.dart            # Modèle de diffusion
│   └── diffusion_service.dart    # Service de génération aléatoire
├── controllers/                   # Couche Contrôleur
│   └── emission_controller.dart  # Coordinateur principal
├── views/                         # Couche Vue
│   ├── home_page.dart            # Page d'accueil
│   └── detail_page.dart          # Page de détails
└── widgets/                       # Widgets réutilisables
    ├── carte_emission.dart       # Carte d'affichage d'émission
    └── grille_emissions.dart     # Grille réactive
```

### Responsabilités par couche

#### 1️⃣ Modèle (Model)

**Fichiers:** `models/emission.dart`, `models/diffusion.dart`, `models/diffusion_service.dart`

**Responsabilités:**

- Définit les classes de données (`Emission`, `Diffusion`)
- Contient la logique métier (formatage de dates, génération aléatoire)
- **Aucune dépendance** vers `flutter/material.dart` ou les widgets
- Classes pures sans BuildContext ou setState

**Exemple:**

```dart
class Emission {
  final String id;
  final String nom;
  final String chaineRadio;
  final String imagePath;
  // ...
}
```

#### 2️⃣ Contrôleur (Controller)

**Fichiers:** `controllers/emission_controller.dart`

**Responsabilités:**

- Coordonne l'interaction entre le modèle et la vue
- Gère la logique de navigation (retourne les données, laisse la vue gérer Navigator)
- Charge et expose les données observables
- Expose des méthodes : `loadEmissions()`, `getEmissions()`, `generateDiffusions()`

**Exemple:**

```dart
class EmissionController {
  final List<Emission> _emissions = [];

  void loadEmissions() { /* ... */ }
  List<Emission> getEmissions() => _emissions;
  Emission? onEmissionSelected(String emissionId) { /* ... */ }
}
```

#### 3️⃣ Vue (View)

**Fichiers:** `views/home_page.dart`, `views/detail_page.dart`, `widgets/`

**Responsabilités:**

- Contient uniquement les widgets d'affichage
- Reçoit les données via les paramètres du constructeur
- Communique avec le contrôleur pour les actions utilisateur
- **Aucune logique métier** – pas de calculs, pas d'accès direct aux sources de données
- Gère la navigation via `Navigator.push`

**Exemple:**

```dart
class HomePage extends StatefulWidget {
  final EmissionController controller;

  const HomePage({required this.controller});

  @override
  State<HomePage> createState() => _HomePageState();
}
```

## 🎯 Fonctionnalités principales

### Page d'accueil (HomePage)

- ✅ Barre d'application (AppBar) ambre avec titre "Vos émissions en streaming"
- ✅ Grille réactive d'émissions (ResponsiveGridList)
- ✅ Barre de navigation inférieure (Accueil, Recherche, Profil)
- ✅ Navigation vers la page de détails au clic sur une émission

### Page de détails (DetailPage)

- ✅ Image avec animation Hero (transition fluide)
- ✅ Titre et chaîne radio affichés dans une barre de titre stylisée
- ✅ Liste des diffusions récentes aléatoires
- ✅ Pour chaque diffusion : icône de volume, date formatée, durée

### Widgets réutilisables

- **CarteEmission** : Affiche une émission avec image, titre et chaîne
- **GrilleEmissions** : Grille réactive utilisant ResponsiveGridList

## 🚀 Comment exécuter l'application

### Prérequis

- Flutter SDK (version ^3.10.4 ou supérieure)
- Android Studio / Xcode (pour les émulateurs ou simulateurs)

### Étapes

1. **Installer les dépendances**

   ```bash
   flutter pub get
   ```

2. **Lancer l'application**

   ```bash
   flutter run
   ```

3. **Chaud rechargement (hot reload)**
   - Appuyez sur `r` dans le terminal pour un rechargement chaud
   - Appuyez sur `R` pour un redémarrage chaud complet

## 🧪 Comment tester l'application

### Test de la grille réactive

1. Lancez l'application
2. Vérifiez que toutes les émissions s'affichent dans une grille réactive
3. Redimensionnez l'écran pour observer l'adaptation automatique

### Test de la navigation

1. Cliquez sur une émission dans la grille
2. Vérifiez que la page de détails s'ouvre avec animation Hero
3. Vérifiez que l'image se transition en douceur
4. Cliquez sur la flèche retour pour revenir à la page d'accueil

### Test de la génération aléatoire

1. Naviguez vers la page de détails
2. Vérifiez que les diffusions ont des dates et durées aléatoires
3. Effectuez un rechargement chaud (r) pour voir de nouvelles données

## 📦 Dépendances

- **flutter**: SDK Flutter
- **responsive_grid**: ^2.9.0 - Pour la grille réactive

## 🎨 Design et UX

### Palette de couleurs

- **Primaire:** Amber (AppBar)
- **Secondaire:** Purple (En-têtes de détails, icônes de volume)
- **Neutre:** Gris clair (Cartes, arrière-plans)

### Animations

- **Hero Animation** : Transition fluide de l'image vers la page de détails
- **Responsive Design** : Grille qui s'adapte à différentes tailles d'écrans

## 📝 Commentaires et Documentation

Chaque classe et méthode est documentée avec des commentaires explicatifs en français. Les fichiers sont organisés logiquement pour faciliter la maintenance future.

## 🔧 Points d'extension

L'architecture MVC facilite l'ajout de nouvelles fonctionnalités :

- **Recherche** : Ajouter une méthode `searchEmissions(String query)` au contrôleur
- **Favoris** : Ajouter une liste de favoris au modèle
- **Filtrage** : Ajouter des méthodes de filtrage au contrôleur
- **Catégorisation** : Ajouter une propriété `categorie` au modèle Emission
- **Provider** : Intégrer Provider pour une gestion d'état plus robuste

## 📱 Compatibilité

- ✅ Android (API 21+)
- ✅ iOS (iOS 11+)
- ✅ Web
- ✅ Windows, macOS, Linux (avec adaptations mineures)

## 👨‍💻 Auteur

Développé pour l'activité n°1 - Cours Développement Mobile Niveau Approfondi

## 📄 Licence

Ce projet est fourni à titre pédagogique.

---

**Dernière mise à jour:** Mai 2026
