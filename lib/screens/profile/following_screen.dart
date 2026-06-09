import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class FollowingScreen extends StatelessWidget {
  const FollowingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Siguiendo (2)')),
      body: ListView(
        children: [
          _buildUserTile('Carlos Fit', 'carlos@example.com', 'C'),
          _buildUserTile('Ana Power', 'ana@example.com', 'A'),
        ],
      ),
    );
  }

  Widget _buildUserTile(String name, String email, String initial) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor: AppColors.primary,
        child: Text(initial, style: const TextStyle(color: Colors.black)),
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