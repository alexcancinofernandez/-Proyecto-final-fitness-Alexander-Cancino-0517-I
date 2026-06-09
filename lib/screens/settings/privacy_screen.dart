import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class PrivacyScreen extends StatefulWidget {
  const PrivacyScreen({super.key});

  @override
  State<PrivacyScreen> createState() => _PrivacyScreenState();
}

class _PrivacyScreenState extends State<PrivacyScreen> {
  bool _profileVisibility = true;
  bool _showWorkouts = true;
  bool _allowMessages = true;
  bool _showStats = true;
  bool _twoFactorAuth = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacidad y Seguridad'),
      ),
      body: ListView(
        children: [
          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Visibilidad del Perfil',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SwitchListTile(
            title: const Text('Perfil Público', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Otros usuarios pueden ver tu perfil', style: TextStyle(color: AppColors.textSecondary)),
            value: _profileVisibility,
            onChanged: (v) => setState(() => _profileVisibility = v),
            activeThumbColor: AppColors.primary,
          ),
          SwitchListTile(
            title: const Text('Mostrar Entrenamientos', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Tus workouts serán visibles para otros', style: TextStyle(color: AppColors.textSecondary)),
            value: _showWorkouts,
            onChanged: (v) => setState(() => _showWorkouts = v),
            activeThumbColor: AppColors.primary,
          ),
          SwitchListTile(
            title: const Text('Mostrar Estadísticas', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Comparte tus stats con la comunidad', style: TextStyle(color: AppColors.textSecondary)),
            value: _showStats,
            onChanged: (v) => setState(() => _showStats = v),
            activeThumbColor: AppColors.primary,
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Mensajes',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SwitchListTile(
            title: const Text('Permitir Mensajes', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Recibir mensajes de otros usuarios', style: TextStyle(color: AppColors.textSecondary)),
            value: _allowMessages,
            onChanged: (v) => setState(() => _allowMessages = v),
            activeThumbColor: AppColors.primary,
          ),

          const Divider(),

          const Padding(
            padding: EdgeInsets.all(20),
            child: Text(
              'Seguridad',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          SwitchListTile(
            title: const Text('Autenticación de Dos Factores', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Mayor seguridad para tu cuenta', style: TextStyle(color: AppColors.textSecondary)),
            value: _twoFactorAuth,
            onChanged: (v) => setState(() => _twoFactorAuth = v),
            activeThumbColor: AppColors.primary,
          ),

          const Divider(),

          ListTile(
            leading: const Icon(Icons.download, color: AppColors.primary),
            title: const Text('Descargar mis datos', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Obtén una copia de tu información', style: TextStyle(color: AppColors.textSecondary)),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.delete_forever, color: AppColors.error),
            title: const Text('Eliminar cuenta', style: TextStyle(color: AppColors.error)),
            subtitle: const Text('Esta acción es irreversible', style: TextStyle(color: AppColors.textSecondary)),
            onTap: () => _showDeleteAccountDialog(context),
          ),
        ],
      ),
    );
  }

  void _showDeleteAccountDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text('Eliminar Cuenta', style: TextStyle(color: AppColors.textPrimary)),
        content: const Text(
          '¿Estás seguro? Esta acción eliminará todos tus datos permanentemente.',
          style: TextStyle(color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Cuenta eliminada'),
                  backgroundColor: AppColors.error,
                ),
              );
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text('Eliminar'),
          ),
        ],
      ),
    );
  }
}