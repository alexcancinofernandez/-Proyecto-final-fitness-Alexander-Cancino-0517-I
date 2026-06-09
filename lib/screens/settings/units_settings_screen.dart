import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class UnitsSettingsScreen extends StatefulWidget {
  const UnitsSettingsScreen({super.key});

  @override
  State<UnitsSettingsScreen> createState() => _UnitsSettingsScreenState();
}

class _UnitsSettingsScreenState extends State<UnitsSettingsScreen> {
  String _weightUnit = 'kg';
  String _distanceUnit = 'cm';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Unidades')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Unidad de Peso', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _buildUnitButton('kg', _weightUnit)),
              const SizedBox(width: 12),
              Expanded(child: _buildUnitButton('lbs', _weightUnit)),
            ],
          ),
          const SizedBox(height: 32),
          const Text('Unidad de Distancia', style: TextStyle(color: AppColors.textSecondary, fontSize: 14)),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(child: _buildUnitButton('cm', _distanceUnit)),
              const SizedBox(width: 12),
              Expanded(child: _buildUnitButton('in', _distanceUnit)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildUnitButton(String unit, String selectedUnit) {
    final isSelected = unit == selectedUnit;
    return GestureDetector(
      onTap: () {
        setState(() {
          if (unit == 'kg' || unit == 'lbs') _weightUnit = unit;
          if (unit == 'cm' || unit == 'in') _distanceUnit = unit;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary.withOpacity(0.1) : AppColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isSelected ? AppColors.primary : AppColors.border),
        ),
        child: Text(
          unit.toUpperCase(),
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? AppColors.primary : AppColors.textPrimary,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}