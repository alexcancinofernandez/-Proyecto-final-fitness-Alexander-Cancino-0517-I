import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../core/theme/app_theme.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeData _currentTheme = AppTheme.darkTheme;
  bool _isDarkMode = true;
  String _primaryColor = 'blue';

  ThemeData get currentTheme => _currentTheme;
  bool get isDarkMode => _isDarkMode;
  String get primaryColor => _primaryColor;

  ThemeProvider() {
    _loadThemeFromPreferences();
  }

  // Cargar tema desde preferencias
  Future<void> _loadThemeFromPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isDarkMode = prefs.getBool('isDarkMode') ?? true;
    _primaryColor = prefs.getString('primaryColor') ?? 'blue';
    _updateTheme();
  }

  // Cambiar modo oscuro/claro
  Future<void> toggleTheme() async {
    _isDarkMode = !_isDarkMode;
    await _saveThemeToPreferences();
    _updateTheme();
    notifyListeners();
  }

  // Establecer modo específico
  Future<void> setDarkMode(bool isDark) async {
    _isDarkMode = isDark;
    await _saveThemeToPreferences();
    _updateTheme();
    notifyListeners();
  }

  // Cambiar color primario
  Future<void> setPrimaryColor(String color) async {
    _primaryColor = color;
    await _saveThemeToPreferences();
    _updateTheme();
    notifyListeners();
  }

  // Actualizar tema basado en preferencias
  void _updateTheme() {
    if (_isDarkMode) {
      _currentTheme = AppTheme.darkTheme;
    } else {
      _currentTheme = ThemeData.light().copyWith(
        primaryColor: _getPrimaryColorValue(),
        colorScheme: ColorScheme.light(
          primary: _getPrimaryColorValue(),
          secondary: const Color(0xFF8B5CF6),
        ),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
      );
    }
  }

  // Obtener valor del color primario
  Color _getPrimaryColorValue() {
    switch (_primaryColor) {
      case 'blue':
        return const Color(0xFF00D9FF);
      case 'purple':
        return const Color(0xFF8B5CF6);
      case 'green':
        return const Color(0xFF10B981);
      case 'orange':
        return const Color(0xFFF59E0B);
      case 'red':
        return const Color(0xFFEF4444);
      case 'pink':
        return const Color(0xFFEC4899);
      default:
        return const Color(0xFF00D9FF);
    }
  }

  // Guardar preferencias
  Future<void> _saveThemeToPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isDarkMode', _isDarkMode);
    await prefs.setString('primaryColor', _primaryColor);
  }

  // Lista de colores disponibles
  List<Map<String, dynamic>> get availableColors => [
        {'name': 'Azul', 'value': 'blue', 'color': const Color(0xFF00D9FF)},
        {'name': 'Morado', 'value': 'purple', 'color': const Color(0xFF8B5CF6)},
        {'name': 'Verde', 'value': 'green', 'color': const Color(0xFF10B981)},
        {'name': 'Naranja', 'value': 'orange', 'color': const Color(0xFFF59E0B)},
        {'name': 'Rojo', 'value': 'red', 'color': const Color(0xFFEF4444)},
        {'name': 'Rosa', 'value': 'pink', 'color': const Color(0xFFEC4899)},
      ];
}