String? validateCompany(String? value) {
  if (value == null || value.isEmpty) {
    return 'Informe a empresa';
  }
  return null;
}
