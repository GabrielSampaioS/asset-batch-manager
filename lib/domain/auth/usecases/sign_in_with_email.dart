import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class SignInWithEmail {
  final AuthRepository repository;

  SignInWithEmail(this.repository);

  Future<LoginResult> call({
    required String email,
    required String password,
  }) async {
    final result = await repository.signInWithEmail(
      email: email,
      password: password,
    );

    if (result != null) {
      return LoginError(result);
    }

    return const LoginSuccess();
  }
}
