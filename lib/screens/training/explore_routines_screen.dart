import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';

class ExploreRoutinesScreen extends StatelessWidget {
  const ExploreRoutinesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.explore),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Rutinas de ejemplo
          _buildRoutineItem(context, 'Pull Day', 'Espalda y Bíceps', 128),
          _buildRoutineItem(context, 'Push Day', 'Pecho y Tríceps', 156),
          _buildRoutineItem(context, 'Leg Day', 'Piernas completas', 203),
          _buildRoutineItem(context, 'Abs Core', 'Abdominales', 45),
        ],
      ),
    );
  }

  // ✅ LÍNEA 72 CORREGIDA: agregado context como parámetro
  Widget _buildRoutineItem(BuildContext context, String name, String description, int exercises) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$exercises ejercicios',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.add_circle, color: AppColors.primary, size: 32),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Rutina $name agregada')),
              );
            },
          ),
        ],
      ),
    );
  }
}