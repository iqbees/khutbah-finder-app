import 'package:flutter/material.dart';
import '../constants/languages.dart';
import '../services/local_storage_service.dart';

class LanguageProvider with ChangeNotifier {
  final LocalStorageService _storageService = LocalStorageService();
  
  String _currentLanguage = 'en';
  Locale _locale = const Locale('en');

  String get currentLanguage => _currentLanguage;
  Locale get locale => _locale;

  LanguageProvider() {
    _init();
  }

  Future<void> _init() async {
    _currentLanguage = await _storageService.getPreferredLanguage();
    _locale = Locale(_currentLanguage);
    notifyListeners();
  }

  Future<void> setLanguage(String languageCode) async {
    if (LanguageConstants.supportedLanguages.contains(languageCode)) {
      _currentLanguage = languageCode;
      _locale = Locale(languageCode);
      await _storageService.setPreferredLanguage(languageCode);
      notifyListeners();
    }
  }

  bool isRTL() {
    return LanguageConstants.isRTL(_currentLanguage);
  }

  String getLanguageName(String code) {
    return LanguageConstants.getLanguageName(code);
  }
}
