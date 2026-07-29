import 'package:flutter/material.dart';

/// Handles login state across the app.
/// Currently validates against a mock guard account — swap `_login`
/// for a real REST call (e.g. http.post to /api/auth/login) once a
/// backend endpoint is available.
class AuthService extends ChangeNotifier {
  bool _isLoggedIn = false;
  String? _guardName;
  bool _isLoading = false;
  String? _error;

  bool get isLoggedIn => _isLoggedIn;
  String? get guardName => _guardName;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    // Simulated network round-trip
    await Future.delayed(const Duration(milliseconds: 900));

    if (username.trim().isEmpty || password.trim().isEmpty) {
      _error = "Username and password can't be empty";
      _isLoading = false;
      notifyListeners();
      return false;
    }

    if (password.length < 4) {
      _error = 'Invalid credentials';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _isLoggedIn = true;
    _guardName = username;
    _isLoading = false;
    notifyListeners();
    return true;
  }

  void logout() {
    _isLoggedIn = false;
    _guardName = null;
    notifyListeners();
  }
}
