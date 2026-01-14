String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe uma senha';
    }

    if (value.length < 6) {
      return 'A senha deve conter no mínimo 6 caracteres';
    }

    return null;
  }