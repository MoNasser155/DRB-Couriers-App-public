import '../languages/languages.dart';

class AppConstants {
  static const String userKey = 'userKey';
  static const String themeKey = 'app_theme_mode';

  static String get questionMark =>
      Languages.currentLanguage.languageCode == 'ar' ? '؟' : '?';
}
