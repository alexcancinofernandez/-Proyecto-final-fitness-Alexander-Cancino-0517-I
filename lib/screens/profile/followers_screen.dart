import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class FollowersScreen extends StatelessWidget {
  const FollowersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Seguidores (1)')),
      body: ListView(
        children: [
          _buildUserTile('Kelly pdz', 'kelly@example.com', 'K'),
        ],
      ),
    );
  }

  Widget _buildUserTile(String name, String email, String initial) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.secondary,
        child: Text(initial, style: const TextStyle(color: Colors.white)),
      ),
      title: Text(name, style: const TextStyle(color: AppColors.textPrimary)),
      subtitle: Text(email, style: const TextStyle(color: AppColors.textSecondary)),
      trailing: OutlinedButton(
        onPressed: () {},
        child: const Text('Siguiendo', style: TextStyle(color: AppColors.textPrimary)),
      ),
    );
  }
}