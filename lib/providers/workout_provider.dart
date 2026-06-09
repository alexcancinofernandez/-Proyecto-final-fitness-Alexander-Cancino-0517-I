import 'package:flutter/foundation.dart';
import '../models/workout_model.dart';
import '../models/routine_model.dart';
import '../services/firestore_service.dart';

class WorkoutProvider extends ChangeNotifier {
  final FirestoreService _firestoreService = FirestoreService();
  
  List<WorkoutModel> _workouts = [];
  List<RoutineModel> _routines = [];
  WorkoutModel? _currentWorkout;
  bool _isLoading = false;
  String? _errorMessage;

  // Getters
  List<WorkoutModel> get workouts => _workouts;
  List<RoutineModel> get routines => _routines;
  WorkoutModel? get currentWorkout => _currentWorkout;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  // Cargar workouts del usuario
  Future<void> loadUserWorkouts(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _firestoreService.getUserWorkouts(userId).listen((workouts) {
        _workouts = workouts;
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Cargar rutinas del usuario
  Future<void> loadUserRoutines(String userId) async {
    _isLoading = true;
    notifyListeners();

    try {
      _firestoreService.getUserRoutines(userId).listen((routines) {
        _routines = routines;
        _isLoading = false;
        notifyListeners();
      });
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Crear workout
  Future<bool> createWorkout(WorkoutModel workout) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firestoreService.createWorkout(workout);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Crear rutina
  Future<bool> createRoutine(RoutineModel routine) async {
    _isLoading = true;
    notifyListeners();

    try {
      await _firestoreService.createRoutine(routine);
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Actualizar workout
  Future<bool> updateWorkout(String workoutId, Map<String, dynamic> data) async {
    try {
      await _firestoreService.updateWorkout(workoutId, data);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Eliminar workout
  Future<bool> deleteWorkout(String workoutId) async {
    try {
      await _firestoreService.deleteWorkout(workoutId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Eliminar rutina
  Future<bool> deleteRoutine(String routineId) async {
    try {
      await _firestoreService.deleteRoutine(routineId);
      return true;
    } catch (e) {
      _errorMessage = e.toString();
      return false;
    }
  }

  // Iniciar workout
  void startWorkout(WorkoutModel workout) {
    _currentWorkout = workout;
    notifyListeners();
  }

  // Finalizar workout
  void finishWorkout() {
    _currentWorkout = null;
    notifyListeners();
  }

  // Obtener rutina por ID
  Future<RoutineModel?> getRoutine(String routineId) async {
    try {
      return await _firestoreService.getRoutine(routineId);
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    }
  }

  // Obtener workout por ID
  Future<WorkoutModel?> getWorkout(String workoutId) async {
    try {
      return await _firestoreService.getWorkout(workoutId);
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    }
  }
}