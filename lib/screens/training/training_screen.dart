import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/auth_provider.dart';
import '../../providers/workout_provider.dart';
import '../../widgets/common/custom_button.dart';
import '../../widgets/workout/routine_card.dart';

class TrainingScreen extends StatefulWidget {
  const TrainingScreen({super.key});

  @override
  State<TrainingScreen> createState() => _TrainingScreenState();
}

class _TrainingScreenState extends State<TrainingScreen> {
  @override
  void initState() {
    super.initState();
    _loadRoutines();
  }

  Future<void> _loadRoutines() async {
    final authProvider = context.read<AuthProvider>();
    final workoutProvider = context.read<WorkoutProvider>();
    if (authProvider.currentUser != null) {
      await workoutProvider.loadUserRoutines(authProvider.currentUser!.uid);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.myTraining),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () => Navigator.pushNamed(context, AppRoutes.workoutHistory)),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(20),
              padding: const EdgeInsets.all(24),
              // ✅ CORRECCIÓN LÍNEA 58: Usar AppColors.primaryGradient en lugar de lista de colores
              decoration: const BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.all(Radius.circular(20)),
              ),
              child: Column(
                children: [
                  Icon(Icons.add_circle_outline, size: 48, color: Colors.black.withValues(alpha: 0.7)),
                  const SizedBox(height: 12),
                  const Text(AppStrings.startEmptyWorkout, textAlign: TextAlign.center, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black)),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () => Navigator.pushNamed(context, AppRoutes.emptyWorkout),
                      style: ElevatedButton.styleFrom(backgroundColor: Colors.black, foregroundColor: AppColors.primary),
                      child: const Text('Comenzar'),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(AppStrings.routines, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                  Row(
                    children: [
                      IconButton(icon: const Icon(Icons.add_circle_outline), color: AppColors.primary, onPressed: () => Navigator.pushNamed(context, AppRoutes.createRoutine)),
                      IconButton(icon: const Icon(Icons.explore), color: AppColors.primary, onPressed: () => Navigator.pushNamed(context, AppRoutes.exploreRoutines)),
                    ],
                  ),
                ],
              ),
            ),
            Consumer<WorkoutProvider>(
              builder: (context, workoutProvider, child) {
                if (workoutProvider.isLoading) {
                  // ✅ CORRECCIÓN LÍNEA 156: Agregado const
                  return const SizedBox(height: 200, child: Center(child: CircularProgressIndicator()));
                }
                if (workoutProvider.routines.isEmpty) {
                  return Container(
                    margin: const EdgeInsets.all(20), padding: const EdgeInsets.all(32),
                    decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
                    child: Column(
                      children: [
                        const Icon(Icons.fitness_center_outlined, size: 64, color: AppColors.textTertiary),
                        const SizedBox(height: 16),
                        const Text('No tienes rutinas creadas', style: TextStyle(color: AppColors.textSecondary, fontSize: 16)),
                        const SizedBox(height: 24),
                        CustomButton(text: AppStrings.newRoutine, onPressed: () => Navigator.pushNamed(context, AppRoutes.createRoutine), fullWidth: false),
                      ],
                    ),
                  );
                }
                return ListView.builder(
                  shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), padding: const EdgeInsets.all(20),
                  itemCount: workoutProvider.routines.length,
                  itemBuilder: (context, index) {
                    final routine = workoutProvider.routines[index];
                    return RoutineCard(
                      routine: routine,
                      onTap: () => Navigator.pushNamed(context, AppRoutes.routineDetail, arguments: {'routineId': routine.id}),
                      onStart: () => Navigator.pushNamed(context, AppRoutes.startRoutine, arguments: {'routineId': routine.id}),
                    );
                  },
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/');
          if (index == 2) Navigator.pushReplacementNamed(context, AppRoutes.profile);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: AppStrings.home),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center), label: AppStrings.training),
          BottomNavigationBarItem(icon: Icon(Icons.person_outlined), label: AppStrings.profile),
        ],
      ),
    );
  }
}