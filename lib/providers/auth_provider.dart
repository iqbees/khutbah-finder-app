import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/local_storage_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final LocalStorageService _storageService = LocalStorageService();

  UserModel? _user;
  bool _isLoading = false;
  String? _error;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _user != null;

  AuthProvider() {
    _init();
  }

  Future<void> _init() async {
    _authService.authStateChanges.listen((User? firebaseUser) async {
      if (firebaseUser != null) {
        await loadUserProfile(firebaseUser.uid);
      } else {
        _user = null;
        notifyListeners();
      }
    });
  }

  Future<void> loadUserProfile(String uid) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _authService.getUserProfile(uid);
      
      // Sync preferred language with local storage
      if (_user != null) {
        await _storageService.setPreferredLanguage(_user!.preferredLanguage);
      }
    } catch (e) {
      _error = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> register({
    required String email,
    required String password,
    String preferredLanguage = 'en',
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _authService.registerWithEmailAndPassword(
        email: email,
        password: password,
        preferredLanguage: preferredLanguage,
      );

      if (_user != null) {
        await _storageService.setPreferredLanguage(preferredLanguage);
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> signIn({
    required String email,
    required String password,
  }) async {
    try {
      _isLoading = true;
      _error = null;
      notifyListeners();

      _user = await _authService.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      if (_user != null) {
        await _storageService.setPreferredLanguage(_user!.preferredLanguage);
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> signOut() async {
    try {
      await _authService.signOut();
      _user = null;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    }
  }

  Future<void> updatePreferredLanguage(String languageCode) async {
    if (_user != null) {
      try {
        _user = _user!.copyWith(preferredLanguage: languageCode);
        await _authService.updateUserProfile(_user!);
        await _storageService.setPreferredLanguage(languageCode);
        notifyListeners();
      } catch (e) {
        _error = e.toString();
        notifyListeners();
      }
    }
  }

  Future<void> toggleBookmark(String khutbahId) async {
    if (_user != null) {
      try {
        final bookmarks = List<String>.from(_user!.bookmarks);
        if (bookmarks.contains(khutbahId)) {
          bookmarks.remove(khutbahId);
        } else {
          bookmarks.add(khutbahId);
        }

        _user = _user!.copyWith(bookmarks: bookmarks);
        await _authService.updateUserProfile(_user!);
        notifyListeners();
      } catch (e) {
        _error = e.toString();
        notifyListeners();
      }
    }
  }

  bool isBookmarked(String khutbahId) {
    return _user?.bookmarks.contains(khutbahId) ?? false;
  }

}

