import 'package:activite_numero1_streaming/models/emission.dart';
import 'package:activite_numero1_streaming/widgets/carte_emission.dart';
import 'package:flutter/material.dart';
import 'package:responsive_grid/responsive_grid.dart';

/// Vue : grille réactive d'émissions (package responsive_grid).
class GrilleEmissions extends StatelessWidget {
  final List<Emission> emissions;
  final Function(Emission) onEmissionTap;

  const GrilleEmissions({
    super.key,
    required this.emissions,
    required this.onEmissionTap,
  });

  @override
  Widget build(BuildContext context) {
    return ResponsiveGridList(
      desiredItemWidth: 150,
      minSpacing: 12,
      children: List.generate(emissions.length, (index) {
        final emission = emissions[index];
        return CarteEmission(
          emission: emission,
          tagStream: 'emission_${emission.id}',
          onTap: () => onEmissionTap(emission),
        );
      }),
    );
  }
}
