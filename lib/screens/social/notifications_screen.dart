import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notificaciones'),
        actions: [
          TextButton(
            onPressed: () {},
            child: const Text('Marcar todas', style: TextStyle(color: AppColors.primary)),
          ),
        ],
      ),
      body: ListView(
        children: [
          _buildNotification(
            'Kelly pdz',
            'le gustó tu entrenamiento',
            'hace 5 minutos',
            Icons.favorite,
            AppColors.error,
            false,
          ),
          _buildNotification(
            'Carlos Fit',
            'comentó en tu post',
            'hace 1 hora',
            Icons.comment,
            AppColors.primary,
            false,
          ),
          _buildNotification(
            'Ana Power',
            'empezó a seguirte',
            'hace 3 horas',
            Icons.person_add,
            AppColors.success,
            true,
          ),
          _buildNotification(
            'AURA',
            '¡Has completado tu racha de 7 días!',
            'hace 1 día',
            Icons.emoji_events,
            AppColors.warning,
            true,
          ),
          _buildNotification(
            'epicgame88',
            'compartió tu entrenamiento',
            'hace 2 días',
            Icons.share,
            AppColors.secondary,
            true,
          ),
        ],
      ),
    );
  }

  Widget _buildNotification(
    String user,
    String action,
    String time,
    IconData icon,
    Color color,
    bool read,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: read ? AppColors.card : AppColors.primary.withOpacity(0.05),
        border: const Border(
          bottom: BorderSide(color: AppColors.border, width: 0.5),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: '$user ',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                          fontSize: 14,
                        ),
                      ),
                      TextSpan(
                        text: action,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  time,
                  style: const TextStyle(
                    color: AppColors.textTertiary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          if (!read)
            Container(
              width: 8,
              height: 8,
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }
}