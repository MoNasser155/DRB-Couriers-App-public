import '../languages/languages.dart';

class AppConstants {
   static String get questionMark =>
      Languages.currentLanguage.languageCode == 'ar' ? '؟' : '?';
}