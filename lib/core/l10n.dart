import 'l10n_user.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Langue courante (fr / en / ar), mémorisée sur l'appareil.
class L10n {
  static final lang = ValueNotifier<String>('fr');
  static const supported = ['fr', 'en', 'ar'];
  static bool get rtl => lang.value == 'ar';
  static TextDirection get dir => rtl ? TextDirection.rtl : TextDirection.ltr;

  static Future<void> init() async {
    final s = (await SharedPreferences.getInstance()).getString('lang');
    if (s != null && supported.contains(s)) lang.value = s;
  }

  static Future<void> set(String l) async {
    lang.value = l;
    await (await SharedPreferences.getInstance()).setString('lang', l);
  }
}

/// Traduit une clé. Les {variables} sont remplacées via [args].
String t(String key, [Map<String, Object?> args = const {}]) {
  final m = _s[key] ?? kUserStrings[key];
  var s = m == null ? key : (m[L10n.lang.value] ?? m['fr'] ?? key);
  args.forEach((k, v) => s = s.replaceAll('{$k}', '$v'));
  return s;
}

/// Pluriel : les formes sont séparées par « | ».
/// fr : 0-1 | 2+   en : 1 | autres   ar : 1 | 2 | 3-10 | 11+
String tn(String key, num n) {
  final f = t(key).split('|');
  final i = switch (L10n.lang.value) {
    'ar' => n == 1 ? 0 : (n == 2 ? 1 : (n <= 10 ? 2 : 3)),
    'en' => n == 1 ? 0 : 1,
    _ => n < 2 ? 0 : 1,
  };
  return f[i.clamp(0, f.length - 1)].replaceAll('{n}', '$n');
}

const _monthNames = {
  'fr': ['Jan', 'Fév', 'Mar', 'Avr', 'Mai', 'Juin', 'Juil', 'Août', 'Sep', 'Oct', 'Nov', 'Déc'],
  'en': ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'],
  'ar': ['جانفي', 'فيفري', 'مارس', 'أفريل', 'ماي', 'جوان', 'جويلية', 'أوت', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'],
};
const _dayNames = {
  'fr': ['Lun', 'Mar', 'Mer', 'Jeu', 'Ven', 'Sam', 'Dim'],
  'en': ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'],
  'ar': ['الاثنين', 'الثلاثاء', 'الأربعاء', 'الخميس', 'الجمعة', 'السبت', 'الأحد'],
};

/// [m] : 1 à 12
String monthName(int m) => _monthNames[L10n.lang.value]![(m - 1).clamp(0, 11)];

/// [d] : 1 (lundi) à 7 (dimanche), comme DateTime.weekday
String weekdayName(int d) => _dayNames[L10n.lang.value]![(d - 1).clamp(0, 6)];

const _s = <String, Map<String, String>>{
  // ----- Général -----
  'da': {'fr': 'DA', 'en': 'DA', 'ar': 'دج'},
  'language': {'fr': 'Langue', 'en': 'Language', 'ar': 'اللغة'},
  'tagline': {'fr': 'Votre voiture, notre priorité', 'en': 'Your car, our priority', 'ar': 'سيارتك أولويتنا'},
  'cancel': {'fr': 'Annuler', 'en': 'Cancel', 'ar': 'إلغاء'},
  'delete': {'fr': 'Supprimer', 'en': 'Delete', 'ar': 'حذف'},
  'save': {'fr': 'Enregistrer', 'en': 'Save', 'ar': 'حفظ'},
  'see_all': {'fr': 'Tout voir', 'en': 'See all', 'ar': 'عرض الكل'},
  'details': {'fr': 'Détails', 'en': 'Details', 'ar': 'التفاصيل'},
  'all': {'fr': 'Toutes', 'en': 'All', 'ar': 'الكل'},
  'no_data': {'fr': 'Aucune donnée', 'en': 'No data', 'ar': 'لا توجد بيانات'},

  // ----- Navigation -----
  'nav_dashboard': {'fr': 'Tableau de bord', 'en': 'Dashboard', 'ar': 'لوحة التحكم'},
  'nav_orders': {'fr': 'Demandes', 'en': 'Requests', 'ar': 'الطلبات'},
  'nav_clients': {'fr': 'Clients', 'en': 'Clients', 'ar': 'العملاء'},
  'nav_services': {'fr': 'Services', 'en': 'Services', 'ar': 'الخدمات'},
  'nav_reviews': {'fr': 'Avis', 'en': 'Reviews', 'ar': 'التقييمات'},
  'nav_reports': {'fr': 'Rapports', 'en': 'Reports', 'ar': 'التقارير'},
  'nav_home': {'fr': 'Accueil', 'en': 'Home', 'ar': 'الرئيسية'},
  'menu': {'fr': 'MENU', 'en': 'MENU', 'ar': 'القائمة'},
  'sync_note': {'fr': 'Données actualisées toutes les 5 secondes', 'en': 'Data refreshed every 5 seconds', 'ar': 'يتم تحديث البيانات كل 5 ثوانٍ'},
  'logout': {'fr': 'Déconnexion', 'en': 'Log out', 'ar': 'تسجيل الخروج'},
  'admin': {'fr': 'Admin', 'en': 'Admin', 'ar': 'المدير'},
  'administrator': {'fr': 'Administrateur', 'en': 'Administrator', 'ar': 'مسؤول النظام'},

  // ----- Connexion / erreurs -----
  'welcome': {'fr': 'Bon retour 👋', 'en': 'Welcome back 👋', 'ar': 'مرحبًا بعودتك 👋'},
  'login_sub': {'fr': 'Connectez-vous à votre espace administration', 'en': 'Sign in to your admin space', 'ar': 'سجّل الدخول إلى فضاء الإدارة'},
  'email': {'fr': 'Email', 'en': 'Email', 'ar': 'البريد الإلكتروني'},
  'password': {'fr': 'Mot de passe', 'en': 'Password', 'ar': 'كلمة المرور'},
  'login': {'fr': 'Connexion', 'en': 'Sign in', 'ar': 'دخول'},
  'srv_down': {
    'fr': 'Serveur injoignable. Vérifiez apiBase et que PHP/MySQL sont démarrés.',
    'en': 'Server unreachable. Check apiBase and that PHP/MySQL are running.',
    'ar': 'تعذّر الاتصال بالخادم. تحقق من apiBase وتشغيل PHP/MySQL.',
  },
  'err_generic': {'fr': 'Erreur {code}', 'en': 'Error {code}', 'ar': 'خطأ {code}'},

  // ----- Tableau de bord -----
  'hello_morning': {'fr': 'Bonjour 👋', 'en': 'Good morning 👋', 'ar': 'صباح الخير 👋'},
  'hello_evening': {'fr': 'Bonsoir 👋', 'en': 'Good evening 👋', 'ar': 'مساء الخير 👋'},
  'last30': {'fr': '30 derniers jours', 'en': 'Last 30 days', 'ar': 'آخر 30 يومًا'},
  'stat_total_orders': {'fr': 'Total des commandes', 'en': 'Total orders', 'ar': 'إجمالي الطلبات'},
  'stat_active_clients': {'fr': 'Clients actifs', 'en': 'Active clients', 'ar': 'العملاء النشطون'},
  'stat_revenue': {'fr': 'Revenus (DA)', 'en': 'Revenue (DA)', 'ar': 'الإيرادات (دج)'},
  'stat_pending': {'fr': 'En attente', 'en': 'Pending', 'ar': 'قيد الانتظار'},
  'vs_prev': {'fr': 'vs 30 j précédents', 'en': 'vs previous 30 days', 'ar': 'مقارنة بالـ30 يومًا السابقة'},
  'to_handle': {'fr': 'À traiter', 'en': 'To handle', 'ar': 'للمعالجة'},
  'no_orders': {'fr': 'Aucune demande', 'en': 'No requests', 'ar': 'لا توجد طلبات'},
  'no_clients': {'fr': 'Aucun client', 'en': 'No clients', 'ar': 'لا يوجد عملاء'},
  'nothing_new': {'fr': 'Rien de nouveau', 'en': 'Nothing new', 'ar': 'لا جديد'},
  'no_reviews': {'fr': 'Aucun avis', 'en': 'No reviews', 'ar': 'لا توجد تقييمات'},
  'revenue_evolution': {'fr': 'Évolution des revenus (milliers DA)', 'en': 'Revenue trend (thousand DA)', 'ar': 'تطور الإيرادات (آلاف الدنانير)'},
  'weekly_rev': {'fr': 'Revenus — 7 derniers jours', 'en': 'Revenue — last 7 days', 'ar': 'الإيرادات — آخر 7 أيام'},
  'pay_detail_30': {'fr': 'Détail des paiements (30 j)', 'en': 'Payment breakdown (30 d)', 'ar': 'تفاصيل المدفوعات (30 يومًا)'},
  'recent_orders': {'fr': 'Demandes récentes', 'en': 'Recent requests', 'ar': 'أحدث الطلبات'},
  'notifications': {'fr': 'Notifications', 'en': 'Notifications', 'ar': 'الإشعارات'},
  'client_reviews': {'fr': 'Avis des clients', 'en': 'Customer reviews', 'ar': 'تقييمات العملاء'},
  'based_on': {'fr': 'Basé sur {n} avis', 'en': 'Based on {n} reviews', 'ar': 'بناءً على {n} تقييم'},
  'rev_by_service_30': {'fr': 'Revenus par service (30 j)', 'en': 'Revenue by service (30 d)', 'ar': 'الإيرادات حسب الخدمة (30 يومًا)'},
  'monthly_report': {'fr': 'Rapport mensuel', 'en': 'Monthly report', 'ar': 'التقرير الشهري'},
  'total_revenue_lbl': {'fr': 'Total revenus', 'en': 'Total revenue', 'ar': 'إجمالي الإيرادات'},
  'n_order': {'fr': 'Nouvelle commande', 'en': 'New order', 'ar': 'طلب جديد'},
  'n_payment': {'fr': 'Paiement reçu', 'en': 'Payment received', 'ar': 'تم استلام الدفع'},
  'n_review': {'fr': 'Nouvel avis client', 'en': 'New customer review', 'ar': 'تقييم جديد من عميل'},
  'ago_now': {'fr': "À l'instant", 'en': 'Just now', 'ar': 'الآن'},
  'ago_min': {'fr': 'Il y a {n} min', 'en': '{n} min ago', 'ar': 'منذ {n} دقيقة'},
  'ago_h': {'fr': 'Il y a {n} h', 'en': '{n} h ago', 'ar': 'منذ {n} ساعة'},
  'ago_d': {'fr': 'Il y a {n} j', 'en': '{n} d ago', 'ar': 'منذ {n} يوم'},

  // ----- Pluriels -----
  'pl_new_requests': {'fr': '{n} nouvelle demande|{n} nouvelles demandes', 'en': '{n} new request|{n} new requests', 'ar': 'طلب جديد واحد|طلبان جديدان|{n} طلبات جديدة|{n} طلبًا جديدًا'},
  'pl_active_clients': {'fr': '{n} client actif|{n} clients actifs', 'en': '{n} active client|{n} active clients', 'ar': 'عميل نشط واحد|عميلان نشطان|{n} عملاء نشطين|{n} عميلًا نشطًا'},
  'pl_orders': {'fr': '{n} commande|{n} commandes', 'en': '{n} order|{n} orders', 'ar': 'طلب واحد|طلبان|{n} طلبات|{n} طلبًا'},
  'pl_requests_total': {'fr': '{n} demande au total|{n} demandes au total', 'en': '{n} request in total|{n} requests in total', 'ar': 'طلب واحد في المجموع|طلبان في المجموع|{n} طلبات في المجموع|{n} طلبًا في المجموع'},
  'pl_clients_reg': {'fr': '{n} client enregistré|{n} clients enregistrés', 'en': '{n} registered client|{n} registered clients', 'ar': 'عميل واحد مسجّل|عميلان مسجّلان|{n} عملاء مسجّلين|{n} عميلًا مسجّلًا'},
  'pl_services': {'fr': '{n} service proposé|{n} services proposés', 'en': '{n} service offered|{n} services offered', 'ar': 'خدمة واحدة متاحة|خدمتان متاحتان|{n} خدمات متاحة|{n} خدمة متاحة'},
  'pl_reviews': {'fr': '{n} avis|{n} avis', 'en': '{n} review|{n} reviews', 'ar': 'تقييم واحد|تقييمان|{n} تقييمات|{n} تقييمًا'},
  'pl_paid_orders': {'fr': '{n} commande payée|{n} commandes payées', 'en': '{n} paid order|{n} paid orders', 'ar': 'طلب واحد مدفوع|طلبان مدفوعان|{n} طلبات مدفوعة|{n} طلبًا مدفوعًا'},
  'pl_stars': {'fr': '{n} étoile|{n} étoiles', 'en': '{n} star|{n} stars', 'ar': 'نجمة واحدة|نجمتان|{n} نجوم|{n} نجمة'},

  // ----- Statuts & paiements -----
  's_nouvelle': {'fr': 'Nouvelle', 'en': 'New', 'ar': 'جديد'},
  's_confirmee': {'fr': 'Confirmée', 'en': 'Confirmed', 'ar': 'مؤكد'},
  's_en_cours': {'fr': 'En cours', 'en': 'In progress', 'ar': 'قيد التنفيذ'},
  's_terminee': {'fr': 'Terminée', 'en': 'Completed', 'ar': 'مكتمل'},
  's_annulee': {'fr': 'Annulée', 'en': 'Cancelled', 'ar': 'ملغى'},
  'p_carte': {'fr': 'Carte bancaire', 'en': 'Bank card', 'ar': 'بطاقة بنكية'},
  'p_especes': {'fr': 'Espèces', 'en': 'Cash', 'ar': 'نقدًا'},
  'p_livraison': {'fr': 'À la livraison', 'en': 'Cash on delivery', 'ar': 'عند التسليم'},

  // ----- Demandes -----
  'mark_paid': {'fr': 'Marquer payé', 'en': 'Mark as paid', 'ar': 'تأكيد الدفع'},
  'paid': {'fr': 'Payé', 'en': 'Paid', 'ar': 'مدفوع'},
  'status': {'fr': 'Statut', 'en': 'Status', 'ar': 'الحالة'},
  'change_status': {'fr': 'Changer le statut', 'en': 'Change status', 'ar': 'تغيير الحالة'},
  'no_orders_cat': {'fr': 'Aucune demande dans cette catégorie', 'en': 'No requests in this category', 'ar': 'لا توجد طلبات في هذه الفئة'},

  // ----- Clients -----
  'no_clients_yet': {'fr': 'Aucun client pour le moment', 'en': 'No clients yet', 'ar': 'لا يوجد عملاء حتى الآن'},

  // ----- Services -----
  'new_service': {'fr': 'Nouveau service', 'en': 'New service', 'ar': 'خدمة جديدة'},
  'edit_service': {'fr': 'Modifier le service', 'en': 'Edit service', 'ar': 'تعديل الخدمة'},
  'service_name': {'fr': 'Nom du service', 'en': 'Service name', 'ar': 'اسم الخدمة'},
  'price_da': {'fr': 'Prix (DA)', 'en': 'Price (DA)', 'ar': 'السعر (دج)'},
  'cat_wash': {'fr': 'Lavage auto', 'en': 'Car wash', 'ar': 'غسيل السيارات'},
  'cat_maint': {'fr': 'Entretien léger', 'en': 'Light maintenance', 'ar': 'صيانة خفيفة'},
  'from': {'fr': 'à partir de', 'en': 'from', 'ar': 'ابتداءً من'},
  'delete_q': {'fr': 'Supprimer ce service ?', 'en': 'Delete this service?', 'ar': 'حذف هذه الخدمة؟'},
  'delete_msg': {'fr': '« {name} » sera définitivement supprimé.', 'en': '“{name}” will be permanently deleted.', 'ar': 'سيتم حذف «{name}» نهائيًا.'},
  'no_services': {'fr': 'Aucun service. Ajoutez-en avec le bouton jaune', 'en': 'No services yet. Add one with the yellow button', 'ar': 'لا توجد خدمات. أضف خدمة بالزر الأصفر'},

  // ----- Avis -----
  'reviews_sub': {'fr': 'Ce que disent vos clients', 'en': 'What your customers say', 'ar': 'ما يقوله عملاؤك'},
  'no_reviews_yet': {'fr': 'Aucun avis pour le moment', 'en': 'No reviews yet', 'ar': 'لا توجد تقييمات حتى الآن'},
  'no_comment': {'fr': '(sans commentaire)', 'en': '(no comment)', 'ar': '(بدون تعليق)'},

  // ----- Rapports -----
  'reports_sub': {'fr': 'Revenus des commandes payées', 'en': 'Revenue from paid orders', 'ar': 'إيرادات الطلبات المدفوعة'},
  'total_revenue': {'fr': 'Revenus totaux', 'en': 'Total revenue', 'ar': 'إجمالي الإيرادات'},
  'rev_by_service': {'fr': 'Revenus par service', 'en': 'Revenue by service', 'ar': 'الإيرادات حسب الخدمة'},
  'payments_detail': {'fr': 'Détail des paiements', 'en': 'Payment breakdown', 'ar': 'تفاصيل المدفوعات'},
};
