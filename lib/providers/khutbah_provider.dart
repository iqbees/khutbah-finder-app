import 'package:flutter/foundation.dart';
import '../models/khutbah_model.dart';
import '../models/search_result_model.dart';
import '../services/firestore_service.dart';
import 'dart:convert';
import '../services/local_storage_service.dart';
import '../services/api_service.dart';

class KhutbahProvider with ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  final ApiService _apiService = ApiService();

  List<KhutbahModel> _khutbahs = [];
  List<KhutbahModel> _bookmarkedKhutbahs = [];
  List<SearchResultModel> _searchResults = [];
  KhutbahModel? _selectedKhutbah;
  bool _isLoading = false;
  String? _error;

  // Filters
  String? _selectedMosque;
  String? _selectedSpeaker;
  DateTime? _startDate;
  DateTime? _endDate;

  List<KhutbahModel> get khutbahs => _khutbahs;
  List<KhutbahModel> get bookmarkedKhutbahs => _bookmarkedKhutbahs;
  List<SearchResultModel> get searchResults => _searchResults;
  KhutbahModel? get selectedKhutbah => _selectedKhutbah;
  bool get isLoading => _isLoading;
  String? get error => _error;

  String? get selectedMosque => _selectedMosque;
  String? get selectedSpeaker => _selectedSpeaker;
  DateTime? get startDate => _startDate;
  DateTime? get endDate => _endDate;

  // Load khutbahs with filters
  Future<void> loadKhutbahs({
    String? mosque,
    String? speaker,
    DateTime? startDate,
    DateTime? endDate,
    int? limit,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      _selectedMosque = mosque;
      _selectedSpeaker = speaker;
      _startDate = startDate;
      _endDate = endDate;
      // Don't notify listeners here - wait until after build
      Future.microtask(() => notifyListeners());

      _firestoreService
          .getApprovedKhutbahs(
            mosque: mosque,
            speaker: speaker,
            startDate: startDate,
            endDate: endDate,
            limit: limit,
          )
          .listen(
            (khutbahs) {
              _khutbahs = khutbahs;
              _isLoading = false;
              notifyListeners();
            },
            onError: (error) {
              _error = error.toString();
              _isLoading = false;
              _khutbahs = [];
              notifyListeners();
            },
          );
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      _khutbahs = [];
      Future.microtask(() => notifyListeners());
    }
  }

  // Search khutbahs
  Future<void> searchKhutbahs(String query, {int topK = 5}) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _searchResults = await _apiService.search(query: query, topK: topK);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load khutbah by ID
  Future<void> loadKhutbahById(String id) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _selectedKhutbah = await _firestoreService.getKhutbahById(id);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Load bookmarked khutbahs
  Future<void> loadBookmarkedKhutbahs(List<String> ids) async {
    try {
      _isLoading = true;
      _error = null;
      Future.microtask(() => notifyListeners());

      if (ids.isEmpty) {
        _bookmarkedKhutbahs = [];
      } else {
        _bookmarkedKhutbahs = await _firestoreService.getKhutbahsByIds(ids);
      }

      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear search results
  void clearSearchResults() {
    _searchResults = [];
    notifyListeners();
  }

  // Clear filters
  void clearFilters() {
    _selectedMosque = null;
    _selectedSpeaker = null;
    _startDate = null;
    _endDate = null;
    notifyListeners();
  }

  // Offline Access
  final LocalStorageService _localStorageService = LocalStorageService();
  List<KhutbahModel> _offlineKhutbahs = [];
  List<String> _offlineKhutbahIds = [];

  List<KhutbahModel> get offlineKhutbahs => _offlineKhutbahs;

  // Load offline khutbahs
  Future<void> loadOfflineKhutbahs() async {
    try {
      _isLoading = true;
      Future.microtask(() => notifyListeners());

      _offlineKhutbahIds = await _localStorageService.getOfflineKhutbahIds();
      final List<KhutbahModel> loadedKhutbahs = [];

      for (var id in _offlineKhutbahIds) {
        final jsonStr = await _localStorageService.getOfflineKhutbah(id);
        if (jsonStr != null) {
          try {
            final Map<String, dynamic> data = jsonDecode(jsonStr);
            loadedKhutbahs.add(KhutbahModel.fromMap(data));
          } catch (e) {
            // Silently fail for individual corrupt files
          }
        }
      }

      _offlineKhutbahs = loadedKhutbahs;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Save khutbah for offline
  Future<void> saveKhutbahForOffline(KhutbahModel khutbah) async {
    try {
      final jsonStr = jsonEncode(khutbah.toJson());
      await _localStorageService.saveOfflineKhutbah(khutbah.id, jsonStr);

      if (!_offlineKhutbahIds.contains(khutbah.id)) {
        _offlineKhutbahIds.add(khutbah.id);
        _offlineKhutbahs.add(khutbah);
        notifyListeners();
      }
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Remove offline khutbah
  Future<void> removeOfflineKhutbah(String khutbahId) async {
    try {
      await _localStorageService.removeOfflineKhutbah(khutbahId);

      _offlineKhutbahIds.remove(khutbahId);
      _offlineKhutbahs.removeWhere((k) => k.id == khutbahId);
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  // Check if khutbah is offline
  bool isKhutbahOffline(String khutbahId) {
    return _offlineKhutbahIds.contains(khutbahId);
  }
}
