/// Textes propres à l'application CLIENT (fr / en / ar).
/// Les clés communes (statuts, paiements, catégories, "il y a…") viennent de l10n.dart.
const kUserStrings = <String, Map<String, String>>{
  // ----- Connexion / inscription -----
  'login_sub_u': {'fr': 'Connectez-vous pour commander vos services', 'en': 'Sign in to order your services', 'ar': 'سجّل الدخول لطلب خدماتك'},
  'no_account': {'fr': "Pas encore de compte ?", 'en': "Don't have an account?", 'ar': 'ليس لديك حساب؟'},
  'create_account': {'fr': 'Créer un compte', 'en': 'Create account', 'ar': 'إنشاء حساب'},
  'register_sub': {'fr': 'Rejoignez Easy Auto en quelques secondes', 'en': 'Join Easy Auto in seconds', 'ar': 'انضم إلى إيزي أوتو في ثوانٍ'},
  'have_account': {'fr': 'Déjà un compte ?', 'en': 'Already have an account?', 'ar': 'لديك حساب بالفعل؟'},
  'full_name': {'fr': 'Nom complet', 'en': 'Full name', 'ar': 'الاسم الكامل'},
  'phone': {'fr': 'Téléphone', 'en': 'Phone', 'ar': 'الهاتف'},
  'confirm_pass': {'fr': 'Confirmer le mot de passe', 'en': 'Confirm password', 'ar': 'تأكيد كلمة المرور'},
  'fill_all': {'fr': 'Veuillez remplir tous les champs', 'en': 'Please fill in all fields', 'ar': 'يرجى ملء جميع الحقول'},
  'pass_short': {'fr': 'Mot de passe : 6 caractères minimum', 'en': 'Password: at least 6 characters', 'ar': 'كلمة المرور: 6 أحرف على الأقل'},
  'pass_mismatch': {'fr': 'Les mots de passe ne correspondent pas', 'en': 'Passwords do not match', 'ar': 'كلمتا المرور غير متطابقتين'},

  // ----- Navigation -----
  'nav_services': {'fr': 'Services', 'en': 'Services', 'ar': 'الخدمات'},
  'nav_my_orders': {'fr': 'Mes commandes', 'en': 'My orders', 'ar': 'طلباتي'},
  'nav_reviews_u': {'fr': 'Avis', 'en': 'Reviews', 'ar': 'التقييمات'},
  'nav_profile': {'fr': 'Profil', 'en': 'Profile', 'ar': 'الملف الشخصي'},

  // ----- Services -----
  'hello_user': {'fr': 'Bonjour {name} 👋', 'en': 'Hello {name} 👋', 'ar': 'مرحبًا {name} 👋'},
  'home_sub': {'fr': 'Que souhaitez-vous pour votre voiture ?', 'en': 'What does your car need today?', 'ar': 'ماذا تحتاج سيارتك اليوم؟'},
  'order_now': {'fr': 'Commander', 'en': 'Order', 'ar': 'اطلب الآن'},
  'no_services_u': {'fr': 'Aucun service disponible', 'en': 'No services available', 'ar': 'لا توجد خدمات متاحة'},

  // ----- Commande -----
  'new_order': {'fr': 'Nouvelle commande', 'en': 'New order', 'ar': 'طلب جديد'},
  'address': {'fr': 'Adresse du service', 'en': 'Service address', 'ar': 'عنوان الخدمة'},
  'vehicle': {'fr': 'Véhicule (marque, modèle, plaque)', 'en': 'Vehicle (make, model, plate)', 'ar': 'السيارة (الماركة، الطراز، اللوحة)'},
  'note_opt': {'fr': 'Remarque (facultatif)', 'en': 'Note (optional)', 'ar': 'ملاحظة (اختياري)'},
  'when': {'fr': 'Date et heure souhaitées', 'en': 'Preferred date & time', 'ar': 'التاريخ والوقت المناسبان'},
  'pick_date': {'fr': 'Choisir la date et l\'heure', 'en': 'Pick date & time', 'ar': 'اختر التاريخ والوقت'},
  'pay_method': {'fr': 'Mode de paiement', 'en': 'Payment method', 'ar': 'طريقة الدفع'},
  'confirm_order': {'fr': 'Confirmer la commande', 'en': 'Confirm order', 'ar': 'تأكيد الطلب'},
  'order_sent': {'fr': 'Commande envoyée ✔', 'en': 'Order sent ✔', 'ar': 'تم إرسال الطلب ✔'},
  'order_need_fields': {'fr': 'Indiquez l\'adresse et la date', 'en': 'Enter the address and date', 'ar': 'أدخل العنوان والتاريخ'},

  // ----- Mes commandes -----
  'my_orders': {'fr': 'Mes commandes', 'en': 'My orders', 'ar': 'طلباتي'},
  'my_orders_sub': {'fr': 'Suivez vos demandes en direct', 'en': 'Track your requests live', 'ar': 'تابع طلباتك مباشرة'},
  'no_my_orders': {'fr': "Vous n'avez pas encore de commande", 'en': "You don't have any orders yet", 'ar': 'ليس لديك أي طلب بعد'},
  'cancel_order': {'fr': 'Annuler la commande', 'en': 'Cancel order', 'ar': 'إلغاء الطلب'},
  'cancel_q': {'fr': 'Annuler cette commande ?', 'en': 'Cancel this order?', 'ar': 'إلغاء هذا الطلب؟'},
  'cancel_msg': {'fr': 'Cette action est définitive.', 'en': 'This cannot be undone.', 'ar': 'لا يمكن التراجع عن هذا الإجراء.'},
  'yes': {'fr': 'Oui', 'en': 'Yes', 'ar': 'نعم'},
  'no': {'fr': 'Non', 'en': 'No', 'ar': 'لا'},
  'scheduled_for': {'fr': 'Prévu le', 'en': 'Scheduled', 'ar': 'الموعد'},

  // ----- Avis -----
  'reviews_title_u': {'fr': 'Avis clients', 'en': 'Customer reviews', 'ar': 'آراء العملاء'},
  'leave_review': {'fr': 'Laisser un avis', 'en': 'Leave a review', 'ar': 'أضف تقييمًا'},
  'your_rating': {'fr': 'Votre note', 'en': 'Your rating', 'ar': 'تقييمك'},
  'your_comment': {'fr': 'Votre commentaire', 'en': 'Your comment', 'ar': 'تعليقك'},
  'send': {'fr': 'Envoyer', 'en': 'Send', 'ar': 'إرسال'},
  'thanks_review': {'fr': 'Merci pour votre avis !', 'en': 'Thanks for your review!', 'ar': 'شكرًا على تقييمك!'},
  'review_count': {'fr': '{n} avis|{n} avis', 'en': '{n} review|{n} reviews', 'ar': '{n} تقييم|تقييمان|{n} تقييمات|{n} تقييمًا'},
  'avg_rating': {'fr': 'Note moyenne', 'en': 'Average rating', 'ar': 'متوسط التقييم'},

  // ----- Profil -----
  'profile': {'fr': 'Mon profil', 'en': 'My profile', 'ar': 'ملفي الشخصي'},
  'edit_profile': {'fr': 'Modifier mes informations', 'en': 'Edit my details', 'ar': 'تعديل معلوماتي'},
  'saved': {'fr': 'Enregistré ✔', 'en': 'Saved ✔', 'ar': 'تم الحفظ ✔'},
  'orders_made': {'fr': 'Commandes passées', 'en': 'Orders placed', 'ar': 'الطلبات المنجزة'},
  'logout_q': {'fr': 'Se déconnecter ?', 'en': 'Log out?', 'ar': 'تسجيل الخروج؟'},
  'our_services': {'fr': 'Nos services', 'en': 'Our services', 'ar': 'خدماتنا'},
  'from_price': {'fr': 'À partir de', 'en': 'From', 'ar': 'ابتداءً من'},
  'your_location': {'fr': 'Votre emplacement', 'en': 'Your location', 'ar': 'موقعك'},
  'pick_on_map': {'fr': 'Choisir sur la carte', 'en': 'Pick on the map', 'ar': 'اختر على الخريطة'},
  'confirm': {'fr': 'Confirmer', 'en': 'Confirm', 'ar': 'تأكيد'},
  'chat_title': {'fr': 'Assistant Easy Auto', 'en': 'Easy Auto Assistant', 'ar': 'مساعد إيزي أوتو'},
  'chat_online': {'fr': 'En ligne', 'en': 'Online', 'ar': 'متصل'},
  'chat_hint': {'fr': 'Posez votre question…', 'en': 'Ask your question…', 'ar': 'اكتب سؤالك…'},
  'chat_welcome': {'fr': 'Bonjour ! 👋 Je suis l’assistant Easy Auto. Posez-moi vos questions sur le lavage, l’entretien, les prix ou les délais.', 'en': 'Hello! 👋 I’m the Easy Auto assistant. Ask me about washing, maintenance, prices or timing.', 'ar': 'مرحباً! 👋 أنا مساعد إيزي أوتو. اسألني عن الغسيل والصيانة والأسعار والمواعيد.'},
  'chat_s1': {'fr': 'Quelle différence entre lavage extérieur et complet ?', 'en': 'Exterior vs full wash: what’s the difference?', 'ar': 'ما الفرق بين الغسيل الخارجي والكامل؟'},
  'chat_s2': {'fr': 'Quels sont vos prix ?', 'en': 'What are your prices?', 'ar': 'ما هي أسعاركم؟'},
  'chat_s3': {'fr': 'Tous les combien faire la vidange ?', 'en': 'How often should I change my oil?', 'ar': 'كل كم يجب تغيير الزيت؟'},
  'chat_s4': {'fr': 'À quoi sert le polissage et cire ?', 'en': 'What does polishing & wax do?', 'ar': 'ما فائدة التلميع والشمع؟'},
  'chat_error': {'fr': 'Désolé, je n’arrive pas à répondre pour le moment.', 'en': 'Sorry, I can’t answer right now.', 'ar': 'عذراً، لا أستطيع الرد حالياً.'},
  'chat_retry': {'fr': 'Réessayer', 'en': 'Retry', 'ar': 'إعادة المحاولة'},
};
