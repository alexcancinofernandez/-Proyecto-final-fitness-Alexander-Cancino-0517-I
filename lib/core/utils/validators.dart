class Validators {
  // Validar email
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'El correo electrónico es requerido';
    }
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Ingresa un correo electrónico válido';
    }
    return null;
  }

  // Validar contraseña
  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }
    if (value.length < 6) {
      return 'La contraseña debe tener al menos 6 caracteres';
    }
    return null;
  }

  // Validar contraseña fuerte
  static String? validateStrongPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'La contraseña es requerida';
    }
    if (value.length < 8) {
      return 'Mínimo 8 caracteres';
    }
    if (!RegExp(r'[A-Z]').hasMatch(value)) {
      return 'Debe contener al menos una mayúscula';
    }
    if (!RegExp(r'[0-9]').hasMatch(value)) {
      return 'Debe contener al menos un número';
    }
    return null;
  }

  // Confirmar contraseña
  static String? Function(String?) validateConfirmPassword(String password) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return 'Confirma tu contraseña';
      }
      if (value != password) {
        return 'Las contraseñas no coinciden';
      }
      return null;
    };
  }

  // Validar nombre
  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre es requerido';
    }
    if (value.length < 3) {
      return 'El nombre debe tener al menos 3 caracteres';
    }
    if (value.length > 50) {
      return 'El nombre no puede exceder 50 caracteres';
    }
    return null;
  }

  // Validar número positivo
  static String? validatePositiveNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }
    final number = double.tryParse(value);
    if (number == null) {
      return 'Ingresa un número válido';
    }
    if (number <= 0) {
      return 'Debe ser mayor que 0';
    }
    return null;
  }

  // Validar número entero positivo
  static String? validatePositiveInteger(String? value) {
    if (value == null || value.isEmpty) {
      return 'Este campo es requerido';
    }
    final number = int.tryParse(value);
    if (number == null) {
      return 'Ingresa un número entero válido';
    }
    if (number <= 0) {
      return 'Debe ser mayor que 0';
    }
    return null;
  }

  // Validar peso
  static String? validateWeight(String? value) {
    if (value == null || value.isEmpty) {
      return 'El peso es requerido';
    }
    final weight = double.tryParse(value);
    if (weight == null) {
      return 'Ingresa un peso válido';
    }
    if (weight < 0) {
      return 'El peso no puede ser negativo';
    }
    if (weight > 1000) {
      return 'El peso parece demasiado alto';
    }
    return null;
  }

  // Validar series
  static String? validateSets(String? value) {
    if (value == null || value.isEmpty) {
      return 'Las series son requeridas';
    }
    final sets = int.tryParse(value);
    if (sets == null) {
      return 'Ingresa un número válido';
    }
    if (sets < 1) {
      return 'Mínimo 1 serie';
    }
    if (sets > 20) {
      return 'Máximo 20 series';
    }
    return null;
  }

  // Validar repeticiones
  static String? validateReps(String? value) {
    if (value == null || value.isEmpty) {
      return 'Las repeticiones son requeridas';
    }
    final reps = int.tryParse(value);
    if (reps == null) {
      return 'Ingresa un número válido';
    }
    if (reps < 1) {
      return 'Mínimo 1 repetición';
    }
    if (reps > 100) {
      return 'Máximo 100 repeticiones';
    }
    return null;
  }

  // Validar nombre de rutina
  static String? validateRoutineName(String? value) {
    if (value == null || value.isEmpty) {
      return 'El nombre de la rutina es requerido';
    }
    if (value.length < 3) {
      return 'Mínimo 3 caracteres';
    }
    if (value.length > 50) {
      return 'Máximo 50 caracteres';
    }
    return null;
  }

  // Validar URL
  static String? validateUrl(String? value) {
    if (value == null || value.isEmpty) {
      return null; // URL opcional
    }
    final urlRegex = RegExp(r'^(https?://)?([\da-z\.-]+)\.([a-z\.]{2,6})([/\w \.-]*)*/?$');
    if (!urlRegex.hasMatch(value)) {
      return 'Ingresa una URL válida';
    }
    return null;
  }

  // Validar teléfono
  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return null; // Teléfono opcional
    }
    final phoneRegex = RegExp(r'^\+?[\d\s-]{10,15}$');
    if (!phoneRegex.hasMatch(value)) {
      return 'Ingresa un teléfono válido';
    }
    return null;
  }

  // Validar campo requerido genérico
  static String? validateRequired(String? value, {String fieldName = 'Este campo'}) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName es requerido';
    }
    return null;
  }

  // Validar longitud mínima
  static String? Function(String?) validateMinLength(int minLength, {String fieldName = 'Este campo'}) {
    return (String? value) {
      if (value == null || value.isEmpty) {
        return '$fieldName es requerido';
      }
      if (value.length < minLength) {
        return '$fieldName debe tener al menos $minLength caracteres';
      }
      return null;
    };
  }

  // Validar longitud máxima
  static String? Function(String?) validateMaxLength(int maxLength, {String fieldName = 'Este campo'}) {
    return (String? value) {
      if (value != null && value.length > maxLength) {
        return '$fieldName no puede exceder $maxLength caracteres';
      }
      return null;
    };
  }
}