import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../models/service_model.dart';

/// Choisit l'image d'un service selon son nom / sa catégorie.
/// Les fichiers sont dans assets/images/ (voir pubspec_additions.yaml).
String serviceAsset(ServiceModel s) {
  final n = s.name.toLowerCase();
  if (n.contains('moteur')) return 'assets/images/engine_cleaning.jpg';
  if (n.contains('polis') || n.contains('cire')) return 'assets/images/polish.jpg';
  if (n.contains('complet')) return 'assets/images/wash_full.jpg';
  if (n.contains('int')) return 'assets/images/wash_interior.jpg';
  if (n.contains('ext')) return 'assets/images/wash_exterior.jpg';
  if (n.contains('vidange') || n.contains('huile')) return 'assets/images/oil_change.jpg';
  if (n.contains('pneu')) return 'assets/images/tires.jpg';
  if (n.contains('clim')) return 'assets/images/ac.jpg';
  return s.category == 'lavage' ? 'assets/images/wash_full.jpg' : 'assets/images/maintenance.jpg';
}

/// Image d'asset arrondie. Si le fichier est absent : dégradé + icône (l'app ne plante jamais).
class AppImage extends StatelessWidget {
  final String asset;
  final double? width, height;
  final double radius;
  final IconData fallbackIcon;
  const AppImage(this.asset, {super.key, this.width, this.height, this.radius = 16, this.fallbackIcon = Icons.directions_car_rounded});

  @override
  Widget build(BuildContext context) => ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: Image.asset(
          asset,
          width: width,
          height: height,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => Container(
            width: width,
            height: height,
            decoration: const BoxDecoration(gradient: LinearGradient(colors: kNavyGrad, begin: Alignment.topLeft, end: Alignment.bottomRight)),
            child: Icon(fallbackIcon, color: kYellow, size: ((height ?? 60) * .4).clamp(20, 48).toDouble()),
          ),
        ),
      );
}
