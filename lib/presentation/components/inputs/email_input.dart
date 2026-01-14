String? validateEmail(String? value) {
  if (value == null || value.isEmpty) {
    return 'Informe um e-mail';
  }
  if (!value.contains('@')) {
    return 'E-mail inválido';
  }
  return null;
}
