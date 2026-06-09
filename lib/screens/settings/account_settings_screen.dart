import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';
import '../../widgets/common/custom_textfield.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cuenta')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          // ✅ LÍNEA 15 CORREGIDA: eliminado const del CustomTextField
          CustomTextField(
            label: 'Correo Electrónico',
            controller: TextEditingController(text: 'empera@aura.com'),
            enabled: false,
          ),
          const SizedBox(height: 24),
          const CustomTextField(
            label: 'Contraseña',
            obscureText: true,
            hint: '••••••••',
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text('Cambiar contraseña', style: TextStyle(color: AppColors.primary)),
            ),
          ),
          const SizedBox(height: 32),
          OutlinedButton(
            onPressed: () {},
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.error,
              side: const BorderSide(color: AppColors.error),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            child: const Text('Eliminar Cuenta'),
          ),
        ],
      ),
    );
  }
}