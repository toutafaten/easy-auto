import 'package:flutter/material.dart';
import '../core/constants.dart';

/// Logo Easy Auto : pastille bleue dégradée, voiture blanche et étincelle jaune (lavage / entretien).
/// Pour utiliser votre vrai logo PNG : placez-le dans assets/logo.png, déclarez-le dans pubspec.yaml
/// puis remplacez _mark() par Image.asset('assets/logo.png', width: size).
///
/// - [textColor]  : couleur de "Easy" (blanc sur fond sombre, kNavy sur fond clair)
/// - [autoColor]  : couleur de "Auto" (jaune sur fond sombre, kBlue sur fond clair)
class EasyAutoLogo extends StatelessWidget {
  final double size;
  final bool showText;
  final String? tagline;
  final Color textColor;
  final Color autoColor;
  const EasyAutoLogo({
    super.key,
    this.size = 40,
    this.showText = true,
    this.tagline,
    this.textColor = Colors.white,
    this.autoColor = kYellow,
  });

  Widget _mark() => SizedBox(
        width: size,
        height: size,
        child: Stack(clipBehavior: Clip.none, children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(size * .3),
              gradient: const LinearGradient(colors: [Color(0xFF1A6BFF), Color(0xFF00A3FF)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              boxShadow: [BoxShadow(color: kBlue.withOpacity(.40), blurRadius: size * .35, offset: Offset(0, size * .12))],
            ),
            child: Icon(Icons.directions_car_filled_rounded, color: Colors.white, size: size * .58),
          ),
          Positioned(
            right: -size * .10,
            top: -size * .10,
            child: Container(
              width: size * .42,
              height: size * .42,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: const LinearGradient(colors: kYellowGrad),
                border: Border.all(color: Colors.white, width: size * .045),
              ),
              child: Icon(Icons.auto_awesome_rounded, color: kNavy, size: size * .24),
            ),
          ),
        ]),
      );

  @override
  Widget build(BuildContext context) {
    if (!showText) return _mark();
    return Row(mainAxisSize: MainAxisSize.min, children: [
      _mark(),
      SizedBox(width: size * .30),
      Flexible(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          RichText(
            text: TextSpan(children: [
              TextSpan(text: 'Easy', style: TextStyle(color: textColor, fontSize: size * .52, fontWeight: FontWeight.w800, letterSpacing: -.5)),
              TextSpan(text: 'Auto', style: TextStyle(color: autoColor, fontSize: size * .52, fontWeight: FontWeight.w800, letterSpacing: -.5)),
            ]),
          ),
          if (tagline != null)
            Text(tagline!, style: TextStyle(color: textColor.withOpacity(.65), fontSize: size * .24, fontWeight: FontWeight.w500)),
        ]),
      ),
    ]);
  }
}
