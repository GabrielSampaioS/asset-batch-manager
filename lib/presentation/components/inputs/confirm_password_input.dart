String? validateConfirmPassword(String? password, String? passwordConfirm) {
  if (password != passwordConfirm) {
    return 'As senhas não coincidem';
  }
  return null;
}
