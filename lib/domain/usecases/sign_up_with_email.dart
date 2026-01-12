import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class SignUpWithEmail {
  final AuthRepository repository;

  SignUpWithEmail(this.repository);

  Future<LoginResult> call({
    required String email,
    required String password,
  }) async {
    final error = await repository.signUpWithEmail(
      email: email,
      password: password,
    );

    if (error != null) {
      return LoginError(error);
    }
    return const LoginSuccess();
  }
}
