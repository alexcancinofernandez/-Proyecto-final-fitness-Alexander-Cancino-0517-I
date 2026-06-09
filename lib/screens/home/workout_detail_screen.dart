import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WorkoutDetailScreen extends StatelessWidget {
  final String workoutId;
  const WorkoutDetailScreen({super.key, required this.workoutId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle del Entrenamiento')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Pierna V', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    _buildInfoChip(Icons.access_time, '2h 3min'),
                    const SizedBox(width: 16),
                    _buildInfoChip(Icons.fitness_center, '15,217 Kg'),
                    const SizedBox(width: 16),
                    _buildInfoChip(Icons.emoji_events, '6 Récords'),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Ejercicios', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
          const SizedBox(height: 16),
          _buildExerciseRow('4 series sentadilla'),
          _buildExerciseRow('4 series extensión pierna'),
          _buildExerciseRow('4 series hack squat'),
          const SizedBox(height: 16),
          TextButton(
            onPressed: () {},
            child: const Text('Ver 3 más', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoChip(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: AppColors.textSecondary),
        const SizedBox(width: 4),
        Text(text, style: const TextStyle(color: AppColors.textSecondary)),
      ],
    );
  }

  Widget _buildExerciseRow(String name) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Container(
            width: 12, height: 12,
            decoration: const BoxDecoration(color: AppColors.success, shape: BoxShape.circle),
          ),
          const SizedBox(width: 12),
          Text(name, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16)),
        ],
      ),
    );
  }
}