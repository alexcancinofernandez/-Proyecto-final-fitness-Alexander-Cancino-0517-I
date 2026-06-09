import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../models/routine_model.dart';
import '../../models/exercise_model.dart';
import '../../providers/auth_provider.dart';
import '../../providers/workout_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/common/custom_textfield.dart';

class CreateRoutineScreen extends StatefulWidget {
  const CreateRoutineScreen({super.key});

  @override
  State<CreateRoutineScreen> createState() => _CreateRoutineScreenState();
}

class _CreateRoutineScreenState extends State<CreateRoutineScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final List<Map<String, dynamic>> _exercises = [];
  bool _isPublic = false;
  bool _isSaving = false;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _addExercise() {
    setState(() {
      _exercises.add({'name': '', 'sets': 3, 'reps': 10, 'weight': 0.0});
    });
  }

  void _removeExercise(int index) {
    setState(() {
      _exercises.removeAt(index);
    });
  }

  Future<void> _saveRoutine() async {
    if (_formKey.currentState!.validate() && _exercises.isNotEmpty) {
      setState(() => _isSaving = true);

      final authProvider = context.read<AuthProvider>();
      final workoutProvider = context.read<WorkoutProvider>();

      List<ExerciseModel> exerciseModels = _exercises.map((ex) {
        return ExerciseModel(
          name: ex['name'] ?? 'Ejercicio',
          sets: ex['sets'] ?? 3,
          reps: ex['reps'] ?? 10,
          weight: (ex['weight'] ?? 0).toDouble(),
        );
      }).toList();

      RoutineModel routine = RoutineModel(
        id: '',
        userId: authProvider.currentUser!.uid,
        name: _nameController.text,
        description: _descriptionController.text,
        exercises: exerciseModels,
        createdAt: DateTime.now(),
        isPublic: _isPublic,
      );

      bool success = await workoutProvider.createRoutine(routine);
      setState(() => _isSaving = false);

      if (success && mounted) Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.newRoutine)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                label: 'Nombre',
                controller: _nameController,
                validator: (v) => v!.isEmpty ? 'Requerido' : null,
              ),
              const SizedBox(height: 24),
              CustomTextField(label: 'Descripción', controller: _descriptionController, maxLines: 3),
              const SizedBox(height: 24),
              SwitchListTile(
                title: const Text('Rutina pública', style: TextStyle(color: AppColors.textPrimary)),
                value: _isPublic,
                onChanged: (v) => setState(() => _isPublic = v),
                activeThumbColor: AppColors.primary, // ✅ CORREGIDO AQUÍ
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Ejercicios', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  IconButton(icon: const Icon(Icons.add_circle, color: AppColors.primary), onPressed: _addExercise),
                ],
              ),
              const SizedBox(height: 16),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _exercises.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      title: Text(_exercises[index]['name'].isEmpty ? 'Ejercicio ${index + 1}' : _exercises[index]['name']),
                      trailing: IconButton(icon: const Icon(Icons.delete, color: AppColors.error), onPressed: () => _removeExercise(index)),
                    ),
                  );
                },
              ),
              const SizedBox(height: 32),
              CustomButton(
                text: 'Crear Rutina',
                onPressed: _isSaving ? null : () { _saveRoutine(); },
                isLoading: _isSaving,
              ),
            ],
          ),
        ),
      ),
    );
  }
}