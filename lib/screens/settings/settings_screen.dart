import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_strings.dart';
import '../../core/routes/app_routes.dart';
import '../../providers/auth_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.settings),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 10),
        children: [
          _buildSettingsTile(Icons.person_outline, AppStrings.profile, () {
            Navigator.pushNamed(context, AppRoutes.editProfile);
          }),
          _buildSettingsTile(Icons.lock_outline, AppStrings.account, () {
            Navigator.pushNamed(context, AppRoutes.accountSettings);
          }),
          _buildSettingsTile(Icons.notifications_outlined, AppStrings.notifications, () {
            Navigator.pushNamed(context, AppRoutes.notificationSettings);
          }),
          _buildSettingsTile(Icons.fitness_center_outlined, AppStrings.workouts, () {
            Navigator.pushNamed(context, AppRoutes.workoutSettings);
          }),
          _buildSettingsTile(Icons.straighten, AppStrings.units, () {
            Navigator.pushNamed(context, AppRoutes.unitsSettings);
          }),
          _buildSettingsTile(Icons.language, AppStrings.language, () {
            Navigator.pushNamed(context, AppRoutes.languageSettings);
          }),
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: OutlinedButton(
              onPressed: () => _showLogoutDialog(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.error,
                side: const BorderSide(color: AppColors.error),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(AppStrings.logout, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2,
        onTap: (index) {
          if (index == 0) Navigator.pushReplacementNamed(context, '/');
          if (index == 1) Navigator.pushReplacementNamed(context, AppRoutes.training);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: AppStrings.home),
          BottomNavigationBarItem(icon: Icon(Icons.fitness_center_outlined), label: AppStrings.training),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: AppStrings.profile),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textPrimary),
      title: Text(title, style: const TextStyle(color: AppColors.textPrimary, fontSize: 16)),
      trailing: const Icon(Icons.chevron_right, color: AppColors.textTertiary),
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
    );
  }

  void _showLogoutDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.card,
        title: const Text(AppStrings.logout, style: TextStyle(color: AppColors.textPrimary)),
        content: const Text('¿Estás seguro de que deseas cerrar sesión?', style: TextStyle(color: AppColors.textSecondary)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar', style: TextStyle(color: AppColors.textSecondary)),
          ),
          ElevatedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await context.read<AuthProvider>().signOut();
              if (context.mounted) {
                Navigator.pushReplacementNamed(context, '/');
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.error),
            child: const Text(AppStrings.logout),
          ),
        ],
      ),
    );
  }
}