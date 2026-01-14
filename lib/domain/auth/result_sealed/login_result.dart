//TODO criar umas separada para companyResult e uma class

sealed class LoginResult {
  const LoginResult();
}

class LoginSuccess extends LoginResult {
  const LoginSuccess();
}

/// AUTH ERRORS
sealed class LoginAuthError extends LoginResult {
  const LoginAuthError();
}

class InvalidEmail extends LoginAuthError {
  const InvalidEmail();
}

class EmailInUse extends LoginAuthError {
  const EmailInUse();
}

class InvalidCredential extends LoginAuthError {
  const InvalidCredential();
}

class UserNotFound extends LoginAuthError {
  const UserNotFound();
}

class WeakPassword extends LoginAuthError {
  const WeakPassword();
}

class WrongPassword extends LoginAuthError {
  const WrongPassword();
}

class UnknownAuthError extends LoginAuthError {
  const UnknownAuthError();
}

// RECUPERAR SENHA
sealed class RecoverPasswordResult extends LoginResult {
  const RecoverPasswordResult();
}

class RecoverPasswordSuccess extends RecoverPasswordResult {
  const RecoverPasswordSuccess();
}

/// COMPANY ERRORS (apenas propagação)
sealed class CompanyError extends LoginResult {
  const CompanyError();
}

class CompanyNotFound extends CompanyError {
  const CompanyNotFound();
}

class CompanyDomainNotAllowed extends CompanyError {
  const CompanyDomainNotAllowed();
}

class CompanyMisconfigured extends CompanyError {
  const CompanyMisconfigured();
}

class CompanyAcessAlowed extends CompanyError {
  const CompanyAcessAlowed();
}
