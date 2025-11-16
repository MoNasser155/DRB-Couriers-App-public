import '../languages/languages.dart';

class AppConstants {
  static const  String userKey = 'userKey';
  static String get questionMark =>
      Languages.currentLanguage.languageCode == 'ar' ? '؟' : '?';
}
