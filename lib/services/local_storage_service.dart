import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  static const String _keyPreferredLanguage = 'preferred_language';
  static const String _keyOfflineKhutbahs = 'offline_khutbahs';

  // Get preferred language
  Future<String> getPreferredLanguage() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyPreferredLanguage) ?? 'en';
  }

  // Set preferred language
  Future<void> setPreferredLanguage(String languageCode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyPreferredLanguage, languageCode);
  }

  // Save khutbah for offline access
  Future<void> saveOfflineKhutbah(String khutbahId, String khutbahJson) async {
    final prefs = await SharedPreferences.getInstance();
    final offlineKhutbahs = prefs.getStringList(_keyOfflineKhutbahs) ?? [];
    
    // Check if already saved
    if (!offlineKhutbahs.contains(khutbahId)) {
      offlineKhutbahs.add(khutbahId);
      await prefs.setStringList(_keyOfflineKhutbahs, offlineKhutbahs);
    }
    
    // Save khutbah data
    await prefs.setString('khutbah_$khutbahId', khutbahJson);
  }

  // Get offline khutbah
  Future<String?> getOfflineKhutbah(String khutbahId) async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('khutbah_$khutbahId');
  }

  // Get all offline khutbah IDs
  Future<List<String>> getOfflineKhutbahIds() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_keyOfflineKhutbahs) ?? [];
  }

  // Remove offline khutbah
  Future<void> removeOfflineKhutbah(String khutbahId) async {
    final prefs = await SharedPreferences.getInstance();
    final offlineKhutbahs = prefs.getStringList(_keyOfflineKhutbahs) ?? [];
    offlineKhutbahs.remove(khutbahId);
    await prefs.setStringList(_keyOfflineKhutbahs, offlineKhutbahs);
    await prefs.remove('khutbah_$khutbahId');
  }

  // Clear all offline data
  Future<void> clearOfflineData() async {
    final prefs = await SharedPreferences.getInstance();
    final offlineKhutbahs = prefs.getStringList(_keyOfflineKhutbahs) ?? [];
    for (var id in offlineKhutbahs) {
      await prefs.remove('khutbah_$id');
    }
    await prefs.remove(_keyOfflineKhutbahs);
  }
}

