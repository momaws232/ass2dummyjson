import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';
import '../services/storage_service.dart';

class AuthProvider with ChangeNotifier {
  final AuthService _authService = AuthService();
  final StorageService _storageService = StorageService();

  User? _user;
  bool _isLoading = false;
  String? _errorMessage;
  bool _isAuthenticated = false;

  User? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _isAuthenticated;

  Future<void> checkAuthStatus() async {
    _isLoading = true;
    notifyListeners();

    try {
      final accessToken = await _storageService.getAccessToken();
      if (accessToken != null && accessToken.isNotEmpty) {
        final result = await _authService.getCurrentUser(accessToken);
        if (result['success']) {
          _user = result['user'];
          _isAuthenticated = true;
          _errorMessage = null;
        } else {
          // Try to refresh token
          final refreshToken = await _storageService.getRefreshToken();
          if (refreshToken != null) {
            await refreshAccessToken();
          } else {
            await logout();
          }
        }
      }
    } catch (e) {
      _errorMessage = e.toString();
    }

    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _authService.login(
        username: username,
        password: password,
      );

      if (result['success']) {
        _user = result['user'];
        _isAuthenticated = true;
        await _storageService.saveTokens(
          accessToken: result['accessToken'],
          refreshToken: result['refreshToken'],
        );
        _errorMessage = null;
        _isLoading = false;
        notifyListeners();
        return true;
      } else {
        _errorMessage = result['message'];
        _isLoading = false;
        notifyListeners();
        return false;
      }
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<void> refreshAccessToken() async {
    try {
      final refreshToken = await _storageService.getRefreshToken();
      if (refreshToken != null) {
        final result = await _authService.refreshToken(refreshToken);
        if (result['success']) {
          await _storageService.saveTokens(
            accessToken: result['accessToken'],
            refreshToken: result['refreshToken'],
          );
          // Get user info with new token
          await checkAuthStatus();
        } else {
          await logout();
        }
      }
    } catch (e) {
      await logout();
    }
  }

  Future<void> logout() async {
    _user = null;
    _isAuthenticated = false;
    _errorMessage = null;
    await _storageService.clearTokens();
    notifyListeners();
  }

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }
}
