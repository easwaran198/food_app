import 'dart:ui';

import 'package:get/get.dart';

import 'languages/en.dart';




class LocalizationService extends Translations {
  // Default locale
  static final locale = const Locale('en', '');

  // fallbackLocale saves the day when the locale gets in trouble
  static final fallbackLocale = const Locale('es', '');

  // Supported languages
  // Needs to be same order with locales
  static final langs = [
    'en',
  ];

  // Supported locales
  // Needs to be same order with langs
  static final locales = [
    const Locale('en', ''),
  ];

  // Keys and their translations
  // Translations are separated maps in `lang` file
  @override
  Map<String, Map<String, String>> get keys => {
    'en': enLang,
  };

  // Gets locale from language, and updates the locale
  void changeLocale(String lang) {
    print("changeLocale called $lang");
    final locale = _getLocaleFromLanguage(lang);
    print("Selected lopcale ${locale}");
    Get.updateLocale(locale);
    print("update Done");
  }

  // Finds language in `langs` list and returns it as Locale
  Locale _getLocaleFromLanguage(String lang) {
    for (int i = 0; i < langs.length; i++) {
      if (lang == langs[i]) return locales[i];
    }
    return Get.locale!;
  }
}
