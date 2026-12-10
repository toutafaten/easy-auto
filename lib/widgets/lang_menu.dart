import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../core/l10n.dart';

/// Sélecteur de langue (Français / English / العربية).
/// [dark] : true sur fond sombre (écran de connexion).
class LangMenu extends StatelessWidget {
  final bool dark;
  const LangMenu({super.key, this.dark = false});

  static const _langs = [('fr', 'Français'), ('en', 'English'), ('ar', 'العربية')];

  @override
  Widget build(BuildContext context) {
    final fg = dark ? Colors.white : kInk;
    return PopupMenuButton<String>(
      tooltip: t('language'),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      onSelected: L10n.set,
      itemBuilder: (_) => [
        for (final l in _langs)
          PopupMenuItem(
            value: l.$1,
            child: Row(children: [
              Icon(l.$1 == L10n.lang.value ? Icons.radio_button_checked_rounded : Icons.radio_button_off_rounded, size: 18, color: l.$1 == L10n.lang.value ? kBlue : kMuted),
              const SizedBox(width: 10),
              Text(l.$2, style: TextStyle(fontWeight: l.$1 == L10n.lang.value ? FontWeight.w800 : FontWeight.w500)),
            ]),
          ),
      ],
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
        decoration: BoxDecoration(color: dark ? Colors.white.withOpacity(.16) : kBg, borderRadius: BorderRadius.circular(20)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.language_rounded, size: 18, color: fg),
          const SizedBox(width: 6),
          Text(L10n.lang.value.toUpperCase(), style: TextStyle(color: fg, fontWeight: FontWeight.w800, fontSize: 12.5)),
        ]),
      ),
    );
  }
}
