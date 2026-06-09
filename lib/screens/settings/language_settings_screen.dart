import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

class LanguageSettingsScreen extends StatefulWidget {
  const LanguageSettingsScreen({super.key});

  @override
  State<LanguageSettingsScreen> createState() => _LanguageSettingsScreenState();
}

class _LanguageSettingsScreenState extends State<LanguageSettingsScreen> {
  String _selectedLanguage = 'es';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Idioma')),
      body: ListView(
        children: [
          RadioListTile<String>(
            title: const Text('Español', style: TextStyle(color: AppColors.textPrimary)),
            value: 'es',
            groupValue: _selectedLanguage,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _selectedLanguage = v!),
          ),
          RadioListTile<String>(
            title: const Text('English', style: TextStyle(color: AppColors.textPrimary)),
            value: 'en',
            groupValue: _selectedLanguage,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _selectedLanguage = v!),
          ),
          RadioListTile<String>(
            title: const Text('Português', style: TextStyle(color: AppColors.textPrimary)),
            value: 'pt',
            groupValue: _selectedLanguage,
            activeColor: AppColors.primary,
            onChanged: (v) => setState(() => _selectedLanguage = v!),
          ),
        ],
      ),
    );
  }
}