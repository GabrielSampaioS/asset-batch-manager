import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class SignInWithGoogle {
  final AuthRepository repository;

  SignInWithGoogle(this.repository);

  Future<LoginResult> call() async {
    final error = await repository.signInWithGoogle();

    if (error != null) {
      return LoginError(error);
    }

    return const LoginSuccess();
  }
}
