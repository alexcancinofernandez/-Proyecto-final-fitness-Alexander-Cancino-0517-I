import 'package:flutter/foundation.dart';
import '../models/user_model.dart';
import '../services/firestore_service.dart';

class ProfileProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  UserModel? _profileUser;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  UserModel? get profileUser => _profileUser;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Cargar perfil de usuario
  Future<void> loadProfile(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _profileUser = await _firestoreService.getUserData(userId);
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Actualizar estadísticas
  Future<bool> updateStats(String userId, Map<String, dynamic> stats) async {
    try {
      await _firestoreService.updateUserStats(userId, stats);
      if (_profileUser?.uid == userId) {
        await loadProfile(userId);
      }
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Actualizar preferencias
  Future<bool> updatePreferences(String userId, Map<String, dynamic> preferences) async {
    try {
      // Implementar actualización de preferencias
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Seguir usuario
  Future<bool> followUser(String followerId, String followingId) async {
    try {
      await _firestoreService.followUser(followerId, followingId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Dejar de seguir usuario
  Future<bool> unfollowUser(String followerId, String followingId) async {
    try {
      await _firestoreService.unfollowUser(followerId, followingId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Calcular estadísticas semanales
  Map<String, double> calculateWeeklyStats(List<dynamic> workouts) {
    double totalHours = 0;
    double totalVolume = 0;
    int totalWorkouts = workouts.length;

    for (var workout in workouts) {
      totalHours += (workout.duration ?? 0) / 60;
      totalVolume += (workout.volume ?? 0);
    }

    return {
      'hours': totalHours,
      'volume': totalVolume,
      'workouts': totalWorkouts.toDouble(),
    };
  }
}