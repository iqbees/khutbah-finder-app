class LanguageConstants {
  static const Map<String, String> languageMap = {
    'ar': 'العربية', // Arabic
    'en': 'English',
    'ur': 'اردو', // Urdu
    'id': 'Bahasa Indonesia',
    'bn': 'বাংলা', // Bengali
    'tr': 'Türkçe', // Turkish
    'ms': 'Bahasa Melayu', // Malay
    'fr': 'Français', // French
    'fa': 'فارسی', // Persian
    'ha': 'Hausa',
    'ps': 'پښتو', // Pashto
  };

  static const List<String> supportedLanguages = [
    'ar',
    'en',
    'ur',
    'id',
    'bn',
    'tr',
    'ms',
    'fr',
    'fa',
    'ha',
    'ps',
  ];

  static const List<String> rtlLanguages = ['ar', 'ur', 'fa', 'ps'];

  static bool isRTL(String languageCode) {
    return rtlLanguages.contains(languageCode);
  }

  static String getLanguageName(String code) {
    return languageMap[code] ?? code;
  }
}
