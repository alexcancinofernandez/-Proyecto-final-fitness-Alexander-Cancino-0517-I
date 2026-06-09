import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class StatisticsScreen extends StatelessWidget {
  const StatisticsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Estadísticas Detalladas')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildStatCard('Volumen Total Levantado', '15,217 Kg', Icons.fitness_center, AppColors.primary),
          const SizedBox(height: 12),
          _buildStatCard('Tiempo Total Entrenando', '114 Horas', Icons.access_time, AppColors.success),
          const SizedBox(height: 12),
          _buildStatCard('Récords Personales', '6', Icons.emoji_events, AppColors.warning),
          const SizedBox(height: 24),
          const Text(
            'Progreso Mensual',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
          ),
          const SizedBox(height: 16),
          Container(
            height: 250,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Center(child: Text('Gráfica de progreso mensual', style: TextStyle(color: AppColors.textTertiary))),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 32),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
                const SizedBox(height: 4),
                Text(value, style: TextStyle(color: color, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}