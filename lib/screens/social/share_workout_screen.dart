import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/common/custom_button.dart';

class ShareWorkoutScreen extends StatelessWidget {
  final String workoutId;

  const ShareWorkoutScreen({super.key, required this.workoutId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Compartir Entrenamiento'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Preview del workout
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.card,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.border),
              ),
              child: const Column(
                children: [
                  Icon(Icons.fitness_center, size: 64, color: AppColors.primary),
                  SizedBox(height: 16),
                  Text(
                    'Pierna V',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.access_time, size: 16, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Text('2h 3min', style: TextStyle(color: AppColors.textSecondary)),
                      SizedBox(width: 16),
                      Icon(Icons.fitness_center, size: 16, color: AppColors.textSecondary),
                      SizedBox(width: 4),
                      Text('15,217 Kg', style: TextStyle(color: AppColors.textSecondary)),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            const Text(
              'Compartir en',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            // Opciones de compartir
            _buildShareOption(Icons.public, 'Feed de AURA', 'Compartir con la comunidad', AppColors.primary),
            _buildShareOption(Icons.link, 'Copiar Enlace', 'Compartir el link', AppColors.secondary),
            _buildShareOption(Icons.share, 'WhatsApp', 'Compartir por WhatsApp', const Color(0xFF25D366)),
            _buildShareOption(Icons.camera_alt, 'Instagram', 'Compartir en Instagram', const Color(0xFFE4405F)),
            _buildShareOption(Icons.message, 'Mensaje', 'Enviar por mensaje', AppColors.info),

            const SizedBox(height: 32),

            // Opciones adicionales
            const Text(
              'Opciones',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 16),

            SwitchListTile(
              title: const Text('Incluir estadísticas', style: TextStyle(color: AppColors.textPrimary)),
              subtitle: const Text('Mostrar volumen y duración', style: TextStyle(color: AppColors.textSecondary)),
              value: true,
              onChanged: (v) {},
              activeThumbColor: AppColors.primary,
            ),
            SwitchListTile(
              title: const Text('Incluir ejercicios', style: TextStyle(color: AppColors.textPrimary)),
              subtitle: const Text('Mostrar lista de ejercicios', style: TextStyle(color: AppColors.textSecondary)),
              value: true,
              onChanged: (v) {},
              activeThumbColor: AppColors.primary,
            ),

            const SizedBox(height: 32),

            CustomButton(
              text: 'Compartir Ahora',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('¡Entrenamiento compartido!'),
                    backgroundColor: AppColors.success,
                  ),
                );
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildShareOption(IconData icon, String title, String subtitle, Color color) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: const TextStyle(color: AppColors.textPrimary)),
        subtitle: Text(subtitle, style: const TextStyle(color: AppColors.textSecondary, fontSize: 12)),
        trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
        onTap: () {},
      ),
    );
  }
}