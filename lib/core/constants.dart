import 'package:flutter/material.dart';
import 'l10n.dart';

// ---------------------------------------------------------------------------
// Palette Easy Auto : bleu + jaune, tons doux pour reposer les yeux
// ---------------------------------------------------------------------------
const kBlue = Color(0xFF1A6BFF);
const kBlueDark = Color(0xFF0A2A5E);
const kBlueLight = Color(0xFF5AA9FF);
const kBlueSoft = Color(0xFFE8F0FF);
const kYellow = Color(0xFFFFC21A);
const kYellowLight = Color(0xFFFFD95A);
const kYellowSoft = Color(0xFFFFF5D6);
const kNavy = Color(0xFF071B33);

const kBg = Color(0xFFF4F7FC); // fond de l'app (bleu très pâle)
const kInk = Color(0xFF12284C); // texte principal
const kMuted = Color(0xFF6B7A99); // texte secondaire
const kLine = Color(0xFFE7EDF8); // bordures / séparateurs

const kGreen = Color(0xFF16A34A);
const kGreenSoft = Color(0xFFE3F6EA);
const kRed = Color(0xFFE5484D);
const kRedSoft = Color(0xFFFDE8E9);
const kOrange = Color(0xFFF59E0B);
const kOrangeSoft = Color(0xFFFEF1D6);
const kTeal = Color(0xFF0891B2);

const kBlueGrad = [Color(0xFF1A6BFF), Color(0xFF4DA3FF)];
const kSkyGrad = [Color(0xFF00A3FF), Color(0xFF5AD1FF)];
const kYellowGrad = [Color(0xFFFFB800), Color(0xFFFFD95A)];
const kNavyGrad = [Color(0xFF071B33), Color(0xFF1A4F8F)];

const kSoftShadow = [BoxShadow(color: Color(0x141A4F8F), blurRadius: 18, offset: Offset(0, 6))];

// ---------------------------------------------------------------------------
// Commandes
// ---------------------------------------------------------------------------
const orderStatuses = ['nouvelle', 'confirmee', 'en_cours', 'terminee', 'annulee'];

Color statusColor(String s) => switch (s) {
      'nouvelle' => kBlue,
      'confirmee' => kTeal,
      'en_cours' => kOrange,
      'terminee' => kGreen,
      _ => kRed,
    };

String statusLabel(String s) => switch (s) {
      'nouvelle' => t('s_nouvelle'),
      'confirmee' => t('s_confirmee'),
      'en_cours' => t('s_en_cours'),
      'terminee' => t('s_terminee'),
      'annulee' => t('s_annulee'),
      _ => s,
    };

IconData statusIcon(String s) => switch (s) {
      'nouvelle' => Icons.fiber_new_rounded,
      'confirmee' => Icons.thumb_up_alt_rounded,
      'en_cours' => Icons.autorenew_rounded,
      'terminee' => Icons.check_circle_rounded,
      _ => Icons.cancel_rounded,
    };

String payLabel(String m) => switch (m) {
      'carte' => t('p_carte'),
      'especes' => t('p_especes'),
      'livraison' => t('p_livraison'),
      _ => m,
    };

IconData payIcon(String m) => switch (m) {
      'carte' => Icons.credit_card_rounded,
      'livraison' => Icons.local_shipping_rounded,
      _ => Icons.payments_rounded,
    };

// ---------------------------------------------------------------------------
// Utilitaires
// ---------------------------------------------------------------------------
String fmtDate(DateTime? d) => d == null
    ? '-'
    : '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} '
        '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

// URL de l'API PHP :
//  - Chrome / PC       : http://localhost/easy_auto_api/api.php
//  - Émulateur Android : http://10.0.2.2/easy_auto_api/api.php
//  - Production        : https://votre-domaine.com/easy_auto_api/api.php
const apiBase = 'http://192.168.1.10/easy_auto_api/api.php';

DateTime? pd(dynamic v) => DateTime.tryParse('$v'.replaceFirst(' ', 'T'));

String fmtDA(num n) => n.round().toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (m) => ' ');

String ago(DateTime? d) {
  if (d == null) return '';
  final x = DateTime.now().difference(d);
  if (x.inMinutes < 1) return t('ago_now');
  if (x.inMinutes < 60) return t('ago_min', {'n': x.inMinutes});
  if (x.inHours < 24) return t('ago_h', {'n': x.inHours});
  return t('ago_d', {'n': x.inDays});
}
