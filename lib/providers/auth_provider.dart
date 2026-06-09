import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/user_model.dart';
import '../services/auth_service.dart';

class AuthProvider extends ChangeNotifier {
  final AuthService _authService = AuthService();
  
  UserModel? _currentUser;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  UserModel? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  bool get isAuthenticated => _currentUser != null;
  User? get firebaseUser => _authService.currentUser;

  // Inicializar
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();

    try {
      if (_authService.currentUser != null) {
        _currentUser = await _authService.getUserData(_authService.currentUser!.uid);
      }
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Iniciar sesión con email
  Future<bool> signInWithEmail(String email, String password) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.signInWithEmail(email, password);
      await initialize();
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e.toString());
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Registrar usuario
  Future<bool> registerWithEmail(String email, String password, String displayName) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      await _authService.registerWithEmail(email, password, displayName);
      await initialize();
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e.toString());
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Cerrar sesión
  Future<void> signOut() async {
    try {
      await _authService.signOut();
      _currentUser = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }

  // Restablecer contraseña
  Future<bool> resetPassword(String email) async {
    try {
      await _authService.resetPassword(email);
      return true;
    } catch (e) {
      _errorMessage = _getErrorMessage(e.toString());
      return false;
    }
  }

  // Actualizar perfil
  Future<bool> updateProfile({String? displayName, String? photoURL}) async {
    try {
      await _authService.updateProfile(displayName: displayName, photoURL: photoURL);
      await initialize();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Escuchar cambios de autenticación
  void listenToAuthChanges() {
    _authService.authStateChanges.listen((user) async {
      if (user != null) {
        _currentUser = await _authService.getUserData(user.uid);
      } else {
        _currentUser = null;
      }
      notifyListeners();
    });
  }

  // Obtener mensaje de error amigable
  String _getErrorMessage(String error) {
    if (error.contains('wrong-password')) {
      return 'Contraseña incorrecta';
    } else if (error.contains('user-not-found')) {
      return 'Usuario no encontrado';
    } else if (error.contains('email-already-in-use')) {
      return 'Este correo ya está registrado';
    } else if (error.contains('invalid-email')) {
      return 'Correo electrónico inválido';
    } else if (error.contains('weak-password')) {
      return 'La contraseña debe tener al menos 6 caracteres';
    } else if (error.contains('network-request-failed')) {
      return 'Error de conexión. Verifica tu internet';
    }
    return 'Ha ocurrido un error. Inténtalo de nuevo';
  }
}