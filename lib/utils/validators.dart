class Validators {
  static String? required(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName est requis';
    }
    return null;
  }

  static String? email(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final regex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!regex.hasMatch(value)) {
      return 'Email invalide';
    }
    return null;
  }

  static String? phone(String? value) {
    if (value == null || value.trim().isEmpty) return null;
    final regex = RegExp(r'^[0-9]{10,13}$');
    if (!regex.hasMatch(value)) {
      return 'Téléphone invalide (10-13 chiffres)';
    }
    return null;
  }

  static String? positiveInt(String? value, String fieldName) {
    if (value == null || value.trim().isEmpty) return null;
    final intVal = int.tryParse(value);
    if (intVal == null || intVal <= 0) {
      return '$fieldName doit être un nombre positif';
    }
    return null;
  }
}
