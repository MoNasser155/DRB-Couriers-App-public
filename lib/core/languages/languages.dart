import 'package:flutter/material.dart';

class Languages {
  static const List<Locale> supportedLocales = [Locale('en'), Locale('ar')];

  static Locale _currentLocale = const Locale('en');

  static Locale get currentLanguage => _currentLocale;

  static void setCurrentLanguage(Locale locale) {
    _currentLocale = locale;
  }
}
