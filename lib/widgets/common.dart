import 'package:flutter/material.dart';
import '../core/constants.dart';

/// Carte blanche arrondie avec ombre douce.
class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final Color color;
  const SoftCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.onTap, this.color = Colors.white});

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(20), border: Border.all(color: kLine), boxShadow: kSoftShadow),
        child: Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(20),
          child: InkWell(borderRadius: BorderRadius.circular(20), onTap: onTap, child: Padding(padding: padding, child: child)),
        ),
      );
}

/// Pastille d'icône colorée.
class IconTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final double size;
  const IconTile(this.icon, {super.key, this.color = kBlue, this.size = 42});

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        decoration: BoxDecoration(color: color.withOpacity(.12), borderRadius: BorderRadius.circular(size * .32)),
        child: Icon(icon, color: color, size: size * .52),
      );
}

/// Avatar avec l'initiale du nom (couleur stable selon le nom).
class InitialAvatar extends StatelessWidget {
  final String name;
  final double size;
  const InitialAvatar(this.name, {super.key, this.size = 42});

  static const _colors = [kBlue, kTeal, kOrange, Color(0xFF7C5CFF), kGreen, kRed];

  @override
  Widget build(BuildContext context) {
    final t = name.trim();
    final c = _colors[(t.isEmpty ? 0 : t.codeUnitAt(0)) % _colors.length];
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(shape: BoxShape.circle, color: c.withOpacity(.14)),
      child: Text(t.isEmpty ? '?' : String.fromCharCode(t.runes.first).toUpperCase(), style: TextStyle(color: c, fontWeight: FontWeight.w800, fontSize: size * .4)),
    );
  }
}

class StarsRow extends StatelessWidget {
  final int n;
  final double size;
  const StarsRow(this.n, {super.key, this.size = 16});

  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
        for (var i = 0; i < 5; i++) Icon(i < n ? Icons.star_rounded : Icons.star_outline_rounded, size: size, color: i < n ? kYellow : kLine),
      ]);
}

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String text;
  const EmptyState({super.key, this.icon = Icons.inbox_rounded, required this.text});

  @override
  Widget build(BuildContext context) => Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Container(
              width: 72,
              height: 72,
              decoration: const BoxDecoration(color: kBlueSoft, shape: BoxShape.circle),
              child: Icon(icon, size: 34, color: kBlue),
            ),
            const SizedBox(height: 12),
            Text(text, textAlign: TextAlign.center, style: const TextStyle(color: kMuted, fontWeight: FontWeight.w600)),
          ]),
        ),
      );
}

/// Titre de page avec sous-titre (utilisé en tête des pages liste).
class PageTitle extends StatelessWidget {
  final String title, subtitle;
  final Widget? trailing;
  const PageTitle({super.key, required this.title, required this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) => Row(children: [
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: kInk)),
            const SizedBox(height: 2),
            Text(subtitle, style: const TextStyle(color: kMuted)),
          ]),
        ),
        if (trailing != null) trailing!,
      ]);
}

/// Centre le contenu et limite sa largeur sur grand écran.
class PageBody extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  const PageBody({super.key, required this.child, this.maxWidth = 1000});

  @override
  Widget build(BuildContext context) => Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(constraints: BoxConstraints(maxWidth: maxWidth), child: child),
      );
}
