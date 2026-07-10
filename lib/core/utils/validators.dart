class Validators {
  static String? username(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingresa un nombre de usuario';
    }
    if (value.trim().length < 3) {
      return 'Debe tener al menos 3 caracteres';
    }
    final validPattern = RegExp(r'^[a-zA-Z0-9_]+$');
    if (!validPattern.hasMatch(value.trim())) {
      return 'Solo letras, números y guion bajo';
    }
    return null;
  }

  static String? password(String? value) {
    if (value == null || value.isEmpty) {
      return 'Ingresa una contraseña';
    }
    if (value.length < 4) {
      return 'Mínimo 4 caracteres';
    }
    return null;
  }

  static String? displayName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingresa tu nombre';
    }
    return null;
  }

  static String? confirmPassword(String? value, String original) {
    if (value != original) {
      return 'Las contraseñas no coinciden';
    }
    return null;
  }
}