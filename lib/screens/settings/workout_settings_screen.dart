import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class WorkoutSettingsScreen extends StatefulWidget {
  const WorkoutSettingsScreen({super.key});

  @override
  State<WorkoutSettingsScreen> createState() => _WorkoutSettingsScreenState();
}

class _WorkoutSettingsScreenState extends State<WorkoutSettingsScreen> {
  bool _autoSave = true;
  String _restTimer = '90';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Entrenamientos')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          SwitchListTile(
            title: const Text('Guardado Automático', style: TextStyle(color: AppColors.textPrimary)),
            subtitle: const Text('Guardar progreso al salir', style: TextStyle(color: AppColors.textSecondary)),
            value: _autoSave,
            onChanged: (v) => setState(() => _autoSave = v),
            activeThumbColor: AppColors.primary,
          ),
          const SizedBox(height: 16),
          const Text('Tiempo de descanso predeterminado (segundos)', style: TextStyle(color: AppColors.textSecondary)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            initialValue: _restTimer,
            decoration: InputDecoration(
              filled: true,
              fillColor: AppColors.surface,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
            dropdownColor: AppColors.card,
            items: ['60', '90', '120', '150'].map((String value) {
              return DropdownMenuItem<String>(value: value, child: Text(value, style: const TextStyle(color: AppColors.textPrimary)));
            }).toList(),
            onChanged: (v) => setState(() => _restTimer = v!),
          ),
        ],
      ),
    );
  }
}