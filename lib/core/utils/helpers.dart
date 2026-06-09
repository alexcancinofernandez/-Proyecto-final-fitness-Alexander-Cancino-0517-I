import 'package:intl/intl.dart';

class Helpers {
  // Formatear fecha
  static String formatDate(DateTime date, {String format = 'dd/MM/yyyy'}) {
    return DateFormat(format, 'es_ES').format(date);
  }

  // Formatear fecha y hora
  static String formatDateTime(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm', 'es_ES').format(date);
  }

  // Tiempo relativo (hace 2 días, hace 1 hora, etc.)
  static String timeAgo(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 365) {
      return 'hace ${difference.inDays ~/ 365} año${difference.inDays ~/ 365 > 1 ? 's' : ''}';
    } else if (difference.inDays > 30) {
      return 'hace ${difference.inDays ~/ 30} mes${difference.inDays ~/ 30 > 1 ? 'es' : ''}';
    } else if (difference.inDays > 0) {
      return 'hace ${difference.inDays} día${difference.inDays > 1 ? 's' : ''}';
    } else if (difference.inHours > 0) {
      return 'hace ${difference.inHours} hora${difference.inHours > 1 ? 's' : ''}';
    } else if (difference.inMinutes > 0) {
      return 'hace ${difference.inMinutes} minuto${difference.inMinutes > 1 ? 's' : ''}';
    } else {
      return 'ahora';
    }
  }

  // Formatear número con separador de miles
  static String formatNumber(double number) {
    final formatter = NumberFormat('#,##0', 'es_ES');
    return formatter.format(number);
  }

  // Formatear peso
  static String formatWeight(double weight, {String unit = 'kg'}) {
    return '${formatNumber(weight)} $unit';
  }

  // Formatear duración (minutos a horas y minutos)
  static String formatDuration(int minutes) {
    if (minutes < 60) {
      return '${minutes}min';
    }
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (remainingMinutes == 0) {
      return '${hours}h';
    }
    return '${hours}h ${remainingMinutes}min';
  }

  // Formatear duración larga
  static String formatDurationLong(int minutes) {
    final hours = minutes ~/ 60;
    final remainingMinutes = minutes % 60;
    if (hours == 0) {
      return '$remainingMinutes minutos';
    }
    if (remainingMinutes == 0) {
      return '$hours horas';
    }
    return '$hours horas y $remainingMinutes minutos';
  }

  // Calcular IMC
  static double calculateBMI(double weight, double height) {
    // height en metros
    return weight / (height * height);
  }

  // Categoría de IMC
  static String getBMICategory(double bmi) {
    if (bmi < 18.5) return 'Bajo peso';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Sobrepeso';
    return 'Obesidad';
  }

  // Calcular volumen total
  static double calculateVolume(int sets, int reps, double weight) {
    return sets * reps * weight;
  }

  // Calcular 1RM (One Rep Max) - Fórmula de Epley
  static double calculateOneRepMax(double weight, int reps) {
    return weight * (1 + reps / 30);
  }

  // Generar color aleatorio para avatares
  static int getRandomColor() {
    final colors = [
      0xFF00D9FF, 0xFF8B5CF6, 0xFF10B981, 0xFFF59E0B,
      0xFFEF4444, 0xFF3B82F6, 0xFFEC4899, 0xFF14B8A6,
    ];
    return colors[DateTime.now().millisecond % colors.length];
  }

  // Obtener inicial del nombre
  static String getInitial(String name) {
    if (name.isEmpty) return '?';
    return name[0].toUpperCase();
  }

  // Truncar texto
  static String truncateText(String text, int maxLength) {
    if (text.length <= maxLength) return text;
    return '${text.substring(0, maxLength)}...';
  }

  // Validar email
  static bool isValidEmail(String email) {
    return RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email);
  }

  // Validar contraseña fuerte
  static bool isStrongPassword(String password) {
    return password.length >= 6;
  }

  // Convertir kg a lbs
  static double kgToLbs(double kg) {
    return kg * 2.20462;
  }

  // Convertir lbs a kg
  static double lbsToKg(double lbs) {
    return lbs / 2.20462;
  }

  // Convertir cm a inches
  static double cmToInches(double cm) {
    return cm / 2.54;
  }

  // Convertir inches a cm
  static double inchesToCm(double inches) {
    return inches * 2.54;
  }
}