sealed class LoginResult {
  const LoginResult();
}

class LoginSuccess extends LoginResult {
  const LoginSuccess();
}

class LoginError extends LoginResult {
  final String message;
  const LoginError(this.message);
}
