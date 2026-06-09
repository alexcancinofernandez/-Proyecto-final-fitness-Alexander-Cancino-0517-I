import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../models/workout_model.dart';
import '../../models/exercise_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/workout_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_textfield.dart';

class EmptyWorkoutScreen extends StatefulWidget {
  const EmptyWorkoutScreen({super.key});

  @override
  State<EmptyWorkoutScreen> createState() => _EmptyWorkoutScreenState();
}

class _EmptyWorkoutScreenState extends State<EmptyWorkoutScreen> {
  final _formKey = GlobalKey<FormState>();
  final _workoutNameController = TextEditingController(text: 'Entrenamiento ${DateFormat('dd/MM/yyyy').format(DateTime.now())}');
  final List<Map<String, dynamic>> _exercises = [];
  int _duration = 0;
  double _totalVolume = 0;
  bool _isSaving = false;

  @override
  void dispose() {
    _workoutNameController.dispose();
    super.dispose();
  }

  void _addExercise() {
    setState(() => _exercises.add({'name': '', 'sets': 3, 'reps': 10, 'weight': 0.0}));
    _calculateTotalVolume();
  }

  void _removeExercise(int index) {
    setState(() {
      _exercises.removeAt(index);
      _calculateTotalVolume();
    });
  }

  // ✅ FUNCIÓN ACTIVADA: Actualiza los datos del ejercicio y recalcula el volumen total
  void _updateExercise(int index, String field, dynamic value) {
    setState(() {
      _exercises[index][field] = value;
      _calculateTotalVolume();
    });
  }

  void _calculateTotalVolume() {
    _totalVolume = _exercises.fold(0, (sum, ex) => sum + ((ex['sets'] ?? 0) * (ex['reps'] ?? 0) * ((ex['weight'] ?? 0).toDouble())));
  }

  Future<void> _saveWorkout() async {
    if (_formKey.currentState!.validate() && _exercises.isNotEmpty) {
      setState(() => _isSaving = true);
      final authProvider = context.read<AuthProvider>();
      final workoutProvider = context.read<WorkoutProvider>();

      List<ExerciseModel> models = _exercises.map((ex) => ExerciseModel(
        name: ex['name'].isEmpty ? 'Ejercicio' : ex['name'],
        sets: ex['sets'] ?? 3,
        reps: ex['reps'] ?? 10,
        weight: (ex['weight'] ?? 0).toDouble(),
      )).toList();

      WorkoutModel workout = WorkoutModel(
        id: '', 
        userId: authProvider.currentUser!.uid, 
        name: _workoutNameController.text,
        date: DateTime.now(), 
        duration: _duration, 
        volume: _totalVolume, 
        exercises: models, 
        isPublic: true,
      );

      bool success = await workoutProvider.createWorkout(workout);
      setState(() => _isSaving = false);

      if (success && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Guardado'), backgroundColor: AppColors.success));
        Navigator.pop(context);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo Entrenamiento'),
        actions: [
          TextButton.icon(
            onPressed: _isSaving ? null : _saveWorkout,
            icon: _isSaving ? const SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.save),
            label: Text(_isSaving ? 'Guardando...' : 'Guardar'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(label: 'Nombre del Entrenamiento', controller: _workoutNameController),
              const SizedBox(height: 24),
              Row(
                children: [
                  const Icon(Icons.access_time, color: AppColors.textSecondary),
                  const SizedBox(width: 8),
                  Text('Duración: $_duration min', style: const TextStyle(color: AppColors.textPrimary, fontSize: 16)),
                  const Spacer(),
                  IconButton(icon: const Icon(Icons.remove_circle_outline), onPressed: _duration > 0 ? () => setState(() => _duration -= 5) : null, color: AppColors.primary),
                  Text('$_duration', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  IconButton(icon: const Icon(Icons.add_circle_outline), onPressed: () => setState(() => _duration += 5), color: AppColors.primary),
                ],
              ),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(12), border: Border.all(color: AppColors.border)),
                child: Row(
                  children: [
                    const Icon(Icons.bar_chart, color: AppColors.success),
                    const SizedBox(width: 12),
                    const Text('Volumen total:', style: TextStyle(color: AppColors.textSecondary)),
                    const Spacer(),
                    Text('${_totalVolume.toStringAsFixed(0)} Kg', style: const TextStyle(color: AppColors.success, fontSize: 20, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(AppStrings.exercises, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  IconButton(icon: const Icon(Icons.add_circle, color: AppColors.primary), onPressed: _addExercise),
                ],
              ),
              const SizedBox(height: 16),
              
              // ✅ LISTVIEW EDITABLE: Ahora genera inputs interactivos para cada ejercicio
              ListView.builder(
                shrinkWrap: true, 
                physics: const NeverScrollableScrollPhysics(), 
                itemCount: _exercises.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    color: AppColors.card,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12), side: const BorderSide(color: AppColors.border)),
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          // Fila 1: Nombre del ejercicio y botón eliminar
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: _exercises[index]['name'],
                                  style: const TextStyle(color: AppColors.textPrimary),
                                  decoration: InputDecoration(
                                    labelText: 'Ejercicio ${index + 1}',
                                    labelStyle: const TextStyle(color: AppColors.textSecondary),
                                    hintText: 'Ej. Press de Banca',
                                    hintStyle: const TextStyle(color: AppColors.textTertiary),
                                    border: const UnderlineInputBorder(),
                                  ),
                                  onChanged: (val) => _updateExercise(index, 'name', val),
                                ),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete, color: AppColors.error),
                                onPressed: () => _removeExercise(index),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          
                          // Fila 2: Inputs numéricos (Series, Reps, Peso)
                          Row(
                            children: [
                              // Series
                              Expanded(
                                child: TextFormField(
                                  initialValue: _exercises[index]['sets'].toString(),
                                  style: const TextStyle(color: AppColors.textPrimary),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Series',
                                    labelStyle: TextStyle(color: AppColors.textSecondary),
                                  ),
                                  onChanged: (val) => _updateExercise(index, 'sets', int.tryParse(val) ?? 0),
                                ),
                              ),
                              const SizedBox(width: 16),
                              
                              // Repeticiones
                              Expanded(
                                child: TextFormField(
                                  initialValue: _exercises[index]['reps'].toString(),
                                  style: const TextStyle(color: AppColors.textPrimary),
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'Reps',
                                    labelStyle: TextStyle(color: AppColors.textSecondary),
                                  ),
                                  onChanged: (val) => _updateExercise(index, 'reps', int.tryParse(val) ?? 0),
                                ),
                              ),
                              const SizedBox(width: 16),
                              
                              // Peso (Kg)
                              Expanded(
                                child: TextFormField(
                                  initialValue: _exercises[index]['weight'].toString(),
                                  style: const TextStyle(color: AppColors.textPrimary),
                                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                                  decoration: const InputDecoration(
                                    labelText: 'Peso (kg)',
                                    labelStyle: TextStyle(color: AppColors.textSecondary),
                                  ),
                                  onChanged: (val) => _updateExercise(index, 'weight', double.tryParse(val) ?? 0.0),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Guardar Entrenamiento',
                onPressed: _isSaving ? null : () => _saveWorkout(),
                isLoading: _isSaving,
              ),
            ],
          ),
        ),
      ),
    );
  }
}