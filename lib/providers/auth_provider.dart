import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../data/models/user_model.dart';
import '../data/repositories/user_repository.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthProvider extends ChangeNotifier {
  final UserRepository _userRepository = UserRepository();

  static const _prefsKey = 'last_logged_user_id';

  AuthStatus _status = AuthStatus.unknown;
  UserModel? _currentUser;
  String? _errorMessage;
  bool _isLoading = false;

  AuthStatus get status => _status;
  UserModel? get currentUser => _currentUser;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _isLoading;
  bool get isAuthenticated => _status == AuthStatus.authenticated;

  /// Se llama al iniciar la app para restaurar sesión (sin login manual)
  Future<void> tryAutoLogin() async {
    _isLoading = true;
    notifyListeners();

    final prefs = await SharedPreferences.getInstance();
    final savedId = prefs.getInt(_prefsKey);

    if (savedId != null) {
      final user = await _userRepository.getById(savedId);
      if (user != null) {
        _currentUser = user;
        _status = AuthStatus.authenticated;
        _isLoading = false;
        notifyListeners();
        return;
      }
    }

    _status = AuthStatus.unauthenticated;
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> login(String username, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final user = await _userRepository.login(
      username: username,
      password: password,
    );

    if (user == null) {
      _errorMessage = 'Usuario o contraseña incorrectos';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _currentUser = user;
    _status = AuthStatus.authenticated;
    _isLoading = false;
    await _persistSession(user.id);
    notifyListeners();
    return true;
  }

  Future<bool> register({
    required String username,
    required String password,
    required String displayName,
  }) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    final user = await _userRepository.register(
      username: username,
      password: password,
      displayName: displayName,
    );

    if (user == null) {
      _errorMessage = 'Ese nombre de usuario ya existe';
      _isLoading = false;
      notifyListeners();
      return false;
    }

    _currentUser = user;
    _status = AuthStatus.authenticated;
    _isLoading = false;
    await _persistSession(user.id);
    notifyListeners();
    return true;
  }

  Future<void> logout() async {
    _currentUser = null;
    _status = AuthStatus.unauthenticated;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_prefsKey);
    notifyListeners();
  }

  /// Usado por ProfileScreen (FASE 3) tras editar datos del usuario
  void updateCurrentUser(UserModel updated) {
    _currentUser = updated;
    notifyListeners();
  }

  Future<void> _persistSession(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_prefsKey, userId);
  }
}