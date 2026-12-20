import 'package:flutter/material.dart';

class AppLocalizations {
  final Locale locale;
  AppLocalizations(this.locale);

  static AppLocalizations of(BuildContext context) =>
      Localizations.of<AppLocalizations>(context, AppLocalizations)!;

  static const supportedLocales = [
    Locale('en'), Locale('ar'), Locale('fr'), Locale('de'), Locale('es'),
  ];

  static String languageName(Locale l) => {
    'en': 'English', 'ar': 'العربية', 'fr': 'Français', 'de': 'Deutsch', 'es': 'Español',
  }[l.languageCode]!;

  String get appName => _t('appName');
  String get tagline => _t('tagline');
  String get splitVideo => _t('splitVideo');
  String get trimVideo => _t('trimVideo');
  String get mergeVideo => _t('mergeVideo');
  String get outputFolder => _t('outputFolder');
  String get donate => _t('donate');
  String get buyMeCoffee => _t('buyMeCoffee');
  String get settings => _t('settings');
  String get language => _t('language');
  String get themes => _t('themes');
  String get about => _t('about');
  String get likeApp => _t('likeApp');
  String get contactUs => _t('contactUs');
  String get copyright => _t('copyright');
  String get splashReminder => _t('splashReminder');
  String get splashReminderBody => _t('splashReminderBody');
  String get getStarted => _t('getStarted');
  String get splitByQuantity => _t('splitByQuantity');
  String get splitByDuration => _t('splitByDuration');
  String get whatsappStatus => _t('whatsappStatus');
  String get quality => _t('quality');
  String get original => _t('original');
  String get save => _t('save');
  String get cancel => _t('cancel');
  String get processing => _t('processing');
  String get done => _t('done');
  String get share => _t('share');
  String get shareTo => _t('shareTo');
  String get selectVideo => _t('selectVideo');
  String get version => _t('version');
  String get build => _t('build');
  String get appDescription => _t('appDescription');
  String get watermark => _t('watermark');
  String get chooseTheme => _t('chooseTheme');
  String get chooseLanguage => _t('chooseLanguage');
  String get noVideoSelected => _t('noVideoSelected');
  String get success => _t('success');
  String get error => _t('error');
  String get openFolder => _t('openFolder');
  String get darkMode => _t('darkMode');
  String get lightMode => _t('lightMode');
  String get developer => _t('developer');
  String get sendEmail => _t('sendEmail');
  String get deleteFile => _t('deleteFile');
  String get delete => _t('delete');
  String get refresh => _t('refresh');
  String get noOutputFiles => _t('noOutputFiles');

  String _t(String key) => _localizedValues[locale.languageCode]?[key] ??
      _localizedValues['en']![key]!;

  static final Map<String, Map<String, String>> _localizedValues = {
    'en': {
      'appName': 'CutStory', 'tagline': 'Professional Video Splitter & Editor',
      'splitVideo': 'Split Video', 'trimVideo': 'Trim Video', 'mergeVideo': 'Merge Video',
      'outputFolder': 'Output Folder', 'donate': 'Donate', 'buyMeCoffee': 'Buy Me a Coffee',
      'settings': 'Settings', 'language': 'Language', 'themes': 'Themes', 'about': 'About',
      'likeApp': 'Like the App', 'contactUs': 'Contact Us',
      'copyright': 'All rights reserved to pointtech91©',
      'splashReminder': 'Support the Developer',
      'splashReminderBody': 'CutStory is free forever. If it helps you, a small donation keeps it alive ☕❤️',
      'getStarted': 'Get Started', 'splitByQuantity': 'Split by Quantity',
      'splitByDuration': 'Split by Duration', 'whatsappStatus': 'WhatsApp Status (30s)',
      'quality': 'Quality', 'original': 'Original', 'save': 'Save', 'cancel': 'Cancel',
      'processing': 'Processing...', 'done': 'Done', 'share': 'Share', 'shareTo': 'Share to',
      'selectVideo': 'Select a Video', 'version': 'Version', 'build': 'Build',
      'appDescription': 'CutStory lets you split, trim and merge videos with professional quality.',
      'watermark': 'CutStory — pointtech91© All rights reserved',
      'chooseTheme': 'Choose a Theme', 'chooseLanguage': 'Choose Language',
      'noVideoSelected': 'No video selected', 'success': 'Operation completed successfully',
      'error': 'Something went wrong', 'openFolder': 'Open Folder',
      'darkMode': 'Dark Mode', 'lightMode': 'Light Mode', 'developer': 'Developer',
      'deleteFile': 'Delete file?', 'delete': 'Delete', 'refresh': 'Refresh',
      'noOutputFiles': 'No exported videos yet.',
    },
    'ar': {
      'appName': 'CutStory', 'tagline': 'مقسّم ومحرّر فيديو احترافي',
      'splitVideo': 'تقسيم الفيديو', 'trimVideo': 'قص الفيديو', 'mergeVideo': 'دمج الفيديو',
      'outputFolder': 'مجلد الإخراج', 'donate': 'تبرّع', 'buyMeCoffee': 'اشترِ لي قهوة',
      'settings': 'الإعدادات', 'language': 'اللغة', 'themes': 'الثيمات', 'about': 'حول التطبيق',
      'likeApp': 'أعجبني التطبيق', 'contactUs': 'تواصل معنا',
      'copyright': 'جميع الحقوق محفوظة للمطور pointtech91©',
      'splashReminder': 'ادعم المطوّر',
      'splashReminderBody': 'تطبيق CutStory مجاني للأبد. إن أعجبك، فتبرّع صغير يُبقيه حياً ☕❤️',
      'getStarted': 'ابدأ الآن', 'splitByQuantity': 'تقسيم حسب الكمية',
      'splitByDuration': 'تقسيم حسب المدة', 'whatsappStatus': 'حالة واتساب (30 ثانية)',
      'quality': 'الجودة', 'original': 'الأصلية', 'save': 'حفظ', 'cancel': 'إلغاء',
      'processing': 'جارٍ المعالجة...', 'done': 'تم', 'share': 'مشاركة', 'shareTo': 'مشاركة إلى',
      'selectVideo': 'اختر فيديو', 'version': 'الإصدار', 'build': 'البناء',
      'appDescription': 'يُتيح لك CutStory تقسيم وقص ودمج الفيديوهات بجودة احترافية.',
      'watermark': 'CutStory — pointtech91© جميع الحقوق محفوظة',
      'chooseTheme': 'اختر ثيماً', 'chooseLanguage': 'اختر اللغة',
      'noVideoSelected': 'لم يتم اختيار فيديو', 'success': 'تمت العملية بنجاح',
      'error': 'حدث خطأ ما', 'openFolder': 'فتح المجلد',
      'darkMode': 'الوضع الليلي', 'lightMode': 'الوضع النهاري', 'developer': 'المطوّر',
      'deleteFile': 'حذف الملف؟', 'delete': 'حذف', 'refresh': 'تحديث',
      'noOutputFiles': 'لا توجد فيديوهات محفوظة حتى الآن.',
    },
    'fr': {
      'appName': 'CutStory', 'tagline': 'Découpeur & éditeur vidéo professionnel',
      'splitVideo': 'Diviser la vidéo', 'trimVideo': 'Rogner la vidéo', 'mergeVideo': 'Fusionner la vidéo',
      'outputFolder': 'Dossier de sortie', 'donate': 'Faire un don', 'buyMeCoffee': 'Offrez-moi un café',
      'settings': 'Paramètres', 'language': 'Langue', 'themes': 'Thèmes', 'about': 'À propos',
      'likeApp': "J'aime l'app", 'contactUs': 'Contactez-nous',
      'copyright': 'Tous droits réservés à pointtech91©',
      'splashReminder': 'Soutenez le développeur',
      'splashReminderBody': "CutStory est gratuit à vie. Un petit don le maintient en vie ☕❤️",
      'getStarted': 'Commencer', 'splitByQuantity': 'Diviser par quantité',
      'splitByDuration': 'Diviser par durée', 'whatsappStatus': 'Statut WhatsApp (30s)',
      'quality': 'Qualité', 'original': 'Original', 'save': 'Enregistrer', 'cancel': 'Annuler',
      'processing': 'Traitement...', 'done': 'Terminé', 'share': 'Partager', 'shareTo': 'Partager vers',
      'selectVideo': 'Sélectionner une vidéo', 'version': 'Version', 'build': 'Build',
      'appDescription': "CutStory vous permet de diviser, rogner et fusionner des vidéos.",
      'watermark': 'CutStory — pointtech91© Tous droits réservés',
      'chooseTheme': 'Choisir un thème', 'chooseLanguage': 'Choisir la langue',
      'noVideoSelected': 'Aucune vidéo sélectionnée', 'success': 'Opération réussie',
      'error': 'Une erreur est survenue', 'openFolder': 'Ouvrir le dossier',
      'darkMode': 'Mode sombre', 'lightMode': 'Mode clair', 'developer': 'Développeur',
      'deleteFile': 'Supprimer le fichier ?', 'delete': 'Supprimer', 'refresh': 'Actualiser',
      'noOutputFiles': 'Aucune vidéo exportée pour le moment.',
    },
    'de': {
      'appName': 'CutStory', 'tagline': 'Professioneller Video-Splitter & Editor',
      'splitVideo': 'Video teilen', 'trimVideo': 'Video zuschneiden', 'mergeVideo': 'Videos zusammenführen',
      'outputFolder': 'Ausgabeordner', 'donate': 'Spenden', 'buyMeCoffee': 'Kauf mir einen Kaffee',
      'settings': 'Einstellungen', 'language': 'Sprache', 'themes': 'Themen', 'about': 'Über',
      'likeApp': 'App gefällt mir', 'contactUs': 'Kontakt',
      'copyright': 'Alle Rechte vorbehalten bei pointtech91©',
      'splashReminder': 'Unterstütze den Entwickler',
      'splashReminderBody': 'CutStory ist für immer kostenlos. Eine kleine Spende hält es am Leben ☕❤️',
      'getStarted': 'Loslegen', 'splitByQuantity': 'Nach Menge teilen',
      'splitByDuration': 'Nach Dauer teilen', 'whatsappStatus': 'WhatsApp-Status (30s)',
      'quality': 'Qualität', 'original': 'Original', 'save': 'Speichern', 'cancel': 'Abbrechen',
      'processing': 'Verarbeitung...', 'done': 'Fertig', 'share': 'Teilen', 'shareTo': 'Teilen mit',
      'selectVideo': 'Video auswählen', 'version': 'Version', 'build': 'Build',
      'appDescription': 'CutStory ermöglicht das Teilen, Zuschneiden und Zusammenführen von Videos.',
      'watermark': 'CutStory — pointtech91© Alle Rechte vorbehalten',
      'chooseTheme': 'Thema wählen', 'chooseLanguage': 'Sprache wählen',
      'noVideoSelected': 'Kein Video ausgewählt', 'success': 'Vorgang erfolgreich',
      'error': 'Etwas ist schiefgelaufen', 'openFolder': 'Ordner öffnen',
      'darkMode': 'Dunkelmodus', 'lightMode': 'Hellmodus', 'developer': 'Entwickler',
      'deleteFile': 'Datei löschen?', 'delete': 'Löschen', 'refresh': 'Aktualisieren',
      'noOutputFiles': 'Noch keine Videos exportiert.',
    },
    'es': {
      'appName': 'CutStory', 'tagline': 'Divisor y editor de video profesional',
      'splitVideo': 'Dividir video', 'trimVideo': 'Recortar video', 'mergeVideo': 'Unir video',
      'outputFolder': 'Carpeta de salida', 'donate': 'Donar', 'buyMeCoffee': 'Invítame un café',
      'settings': 'Ajustes', 'language': 'Idioma', 'themes': 'Temas', 'about': 'Acerca de',
      'likeApp': 'Me gusta la app', 'contactUs': 'Contáctanos',
      'copyright': 'Todos los derechos reservados a pointtech91©',
      'splashReminder': 'Apoya al desarrollador',
      'splashReminderBody': 'CutStory es gratis para siempre. Una pequeña donación lo mantiene vivo ☕❤️',
      'getStarted': 'Comenzar', 'splitByQuantity': 'Dividir por cantidad',
      'splitByDuration': 'Dividir por duración', 'whatsappStatus': 'Estado de WhatsApp (30s)',
      'quality': 'Calidad', 'original': 'Original', 'save': 'Guardar', 'cancel': 'Cancelar',
      'processing': 'Procesando...', 'done': 'Hecho', 'share': 'Compartir', 'shareTo': 'Compartir con',
      'selectVideo': 'Seleccionar video', 'version': 'Versión', 'build': 'Build',
      'appDescription': 'CutStory te permite dividir, recortar y unir videos con calidad profesional.',
      'watermark': 'CutStory — pointtech91© Todos los derechos reservados',
      'chooseTheme': 'Elige un tema', 'chooseLanguage': 'Elige idioma',
      'noVideoSelected': 'Ningún video seleccionado', 'success': 'Operación completada',
      'error': 'Algo salió mal', 'openFolder': 'Abrir carpeta',
      'darkMode': 'Modo oscuro', 'lightMode': 'Modo claro', 'developer': 'Desarrollador',
      'deleteFile': '¿Eliminar archivo?', 'delete': 'Eliminar', 'refresh': 'Actualizar',
      'noOutputFiles': 'Aún no hay videos exportados.'
    },
  };
}

class AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const AppLocalizationsDelegate();
  @override
  bool isSupported(Locale locale) => ['en', 'ar', 'fr', 'de', 'es'].contains(locale.languageCode);
  @override
  Future<AppLocalizations> load(Locale locale) async => AppLocalizations(locale);
  @override
  bool shouldReload(AppLocalizationsDelegate old) => false;
}
