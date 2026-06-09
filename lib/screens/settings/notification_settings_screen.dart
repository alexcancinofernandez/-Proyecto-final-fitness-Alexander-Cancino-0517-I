import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  bool _pushNotifications = true;
  bool _emailNotifications = false;
  bool _workoutReminders = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notificaciones')),
      body: ListView(
        children: [
          SwitchListTile(
            title: const Text('Notificaciones Push', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Recibir alertas en el dispositivo', style: TextStyle(color: AppColors.textSecondary)),
            value: _pushNotifications,
            onChanged: (v) => setState(() => _pushNotifications = v),
            activeThumbColor: AppColors.primary,
          ),
          SwitchListTile(
            title: const Text('Notificaciones por Email', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Recibir resúmenes semanales', style: TextStyle(color: AppColors.textSecondary)),
            value: _emailNotifications,
            onChanged: (v) => setState(() => _emailNotifications = v),
            activeThumbColor: AppColors.primary,
          ),
          SwitchListTile(
            title: const Text('Recordatorios de Entrenamiento', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Avisos para no perder el ritmo', style: TextStyle(color: AppColors.textSecondary)),
            value: _workoutReminders,
            onChanged: (v) => setState(() => _workoutReminders = v),
            activeThumbColor: AppColors.primary,
          ),
        ],
      ),
    );
  }
}