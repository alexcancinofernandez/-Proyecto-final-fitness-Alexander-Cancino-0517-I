import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StartRoutineScreen extends StatefulWidget {
  final String routineId;

  const StartRoutineScreen({super.key, required this.routineId});

  @override
  State<StartRoutineScreen> createState() => _StartRoutineScreenState();
}

class _StartRoutineScreenState extends State<StartRoutineScreen> {
  bool _isRunning = false;
  // ✅ LÍNEA 16 CORREGIDA: agregado final
  final Duration _elapsedTime = Duration.zero;
  int _currentExercise = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isRunning ? 'Entrenando' : 'Listo para empezar'),
        actions: [
          if (_isRunning)
            IconButton(
              icon: const Icon(Icons.stop),
              onPressed: _finishWorkout,
              color: AppColors.error,
            ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(32),
            color: AppColors.surface,
            child: Column(
              children: [
                Text(
                  _isRunning
                      ? '${_elapsedTime.inMinutes.toString().padLeft(2, '0')}:${(_elapsedTime.inSeconds % 60).toString().padLeft(2, '0')}'
                      : '00:00',
                  style: TextStyle(
                    fontSize: 64,
                    fontWeight: FontWeight.bold,
                    color: _isRunning ? AppColors.primary : AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _isRunning ? 'Tiempo transcurrido' : 'Presiona empezar',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(20),
              children: [
                _buildExerciseCard('Sentadilla', 4, 10, 100, 0),
                _buildExerciseCard('Press de Banca', 4, 8, 80, 1),
                _buildExerciseCard('Peso Muerto', 3, 12, 120, 2),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.surface,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, -5),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: _isRunning ? null : _startWorkout,
              style: ElevatedButton.styleFrom(
                backgroundColor: _isRunning ? AppColors.error : AppColors.success,
                padding: const EdgeInsets.symmetric(vertical: 20),
              ),
              child: Text(
                _isRunning ? 'Terminar Entrenamiento' : 'Empezar Entrenamiento',
                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseCard(String name, int sets, int reps, double weight, int index) {
    final isActive = index == _currentExercise;
    
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isActive ? AppColors.primary.withValues(alpha: 0.1) : AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isActive ? AppColors.primary : AppColors.border,
          width: isActive ? 2 : 1,
        ),
      ),
      child: Row(
        children: [
          if (isActive)
            Container(
              width: 8,
              height: 40,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
          if (!isActive) const SizedBox(width: 8),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$sets series x $reps reps @ ${weight}kg',
                  style: const TextStyle(color: AppColors.textSecondary),
                ),
              ],
            ),
          ),
          if (isActive)
            ElevatedButton(
              onPressed: () {
                setState(() {
                  if (_currentExercise < 2) _currentExercise++;
                });
              },
              child: const Text('Completar'),
            ),
        ],
      ),
    );
  }

  void _startWorkout() {
    setState(() {
      _isRunning = true;
    });
  }

  void _finishWorkout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Finalizar Entrenamiento'),
        content: const Text('¿Estás seguro de que deseas terminar?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('¡Entrenamiento completado!'),
                  backgroundColor: AppColors.success,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Terminar'),
          ),
        ],
      ),
    );
  }
}