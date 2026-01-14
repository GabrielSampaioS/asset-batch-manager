import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';

String mapLoginResultToMessage(LoginResult result) {
  return switch (result) {
    // ===== AUTH =====
    EmailInUse() => 'Email já em uso',
    WeakPassword() => 'Senha fraca',
    InvalidEmail() => 'E-mail inválido',
    UserNotFound() => 'E-mail não cadastrado',
    WrongPassword() => 'Senha incorreta',
    UnknownAuthError() => 'Erro inesperado ao autenticar',
    InvalidCredential() => 'Credencial invalidas',

    // ===== COMPANY =====
    CompanyNotFound() => 'Empresa não localizada',
    CompanyDomainNotAllowed() =>
      'Domínio de e-mail não permitido para esta empresa',
    CompanyMisconfigured() => 'Empresa sem configuração de acesso',

    //RecoverPassword
    RecoverPasswordSuccess() =>
      'Se o e-mail estiver registrado, enviamos o link de recuperação',

    // ===== FALLBACK =====
    _ => 'Erro inesperado',
  };
}
