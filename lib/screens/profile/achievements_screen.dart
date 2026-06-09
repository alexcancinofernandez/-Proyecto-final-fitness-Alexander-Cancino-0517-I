import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Récords y Logros'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // Resumen - LÍNEA 20 CORREGIDA (gradiente)
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,  // ✅ CORREGIDO
              borderRadius: BorderRadius.all(Radius.circular(16)),
            ),
            child: const Row(
              children: [
                Icon(Icons.emoji_events, color: Colors.black, size: 48),
                SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '6 Récords',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      Text(
                        '¡Sigue así, campeón!',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          const Text(
            'Récords Personales',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          _buildRecordCard('Press de Banca', '80 kg', Icons.fitness_center, AppColors.primary),
          _buildRecordCard('Sentadilla', '100 kg', Icons.fitness_center, AppColors.success),
          _buildRecordCard('Peso Muerto', '120 kg', Icons.fitness_center, AppColors.warning),
          _buildRecordCard('Press Militar', '60 kg', Icons.fitness_center, AppColors.secondary),
          _buildRecordCard('Remo con Barra', '70 kg', Icons.fitness_center, AppColors.info),

          const SizedBox(height: 24),

          const Text(
            'Logros Desbloqueados',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 16),

          _buildAchievementCard(
            'Primer Entrenamiento',
            'Completaste tu primer workout',
            Icons.flag,
            AppColors.success,
            true,
          ),
          _buildAchievementCard(
            '10 Entrenamientos',
            'Completaste 10 workouts',
            Icons.local_fire_department,
            AppColors.warning,
            true,
          ),
          _buildAchievementCard(
            '100 Entrenamientos',
            'Completaste 100 workouts',
            Icons.star,
            AppColors.primary,
            false,
          ),
          _buildAchievementCard(
            'Racha de 7 días',
            'Entrenaste 7 días seguidos',
            Icons.whatshot,
            AppColors.error,
            true,
          ),
          _buildAchievementCard(
            'Volumen Máximo',
            'Superaste 20,000 kg en un workout',
            Icons.trending_up,
            AppColors.secondary,
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildRecordCard(String name, String value, IconData icon, Color color) {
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
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(
                fontSize: 16,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAchievementCard(
    String title,
    String description,
    IconData icon,
    Color color,
    bool unlocked,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        // ✅ LÍNEA 168 CORREGIDA: conValues en lugar de withOpacity
        color: unlocked ? color.withValues(alpha: 0.1) : AppColors.card.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: unlocked ? color : AppColors.border,
          width: unlocked ? 2 : 1,
        ),
        // ✅ LÍNEA 174 CORREGIDA: eliminado 'opacity' que no existe
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              // ✅ LÍNEA 181 CORREGIDA: withValues en lugar de withOpacity
              color: unlocked ? color.withValues(alpha: 0.2) : AppColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: unlocked ? color : AppColors.textTertiary,
              size: 28,
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: unlocked ? AppColors.textPrimary : AppColors.textTertiary,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: unlocked ? AppColors.textSecondary : AppColors.textTertiary,
                  ),
                ),
              ],
            ),
          ),
          if (unlocked)
            const Icon(Icons.check_circle, color: AppColors.success, size: 24)
          else
            const Icon(Icons.lock_outline, color: AppColors.textTertiary, size: 24),
        ],
      ),
    );
  }
}