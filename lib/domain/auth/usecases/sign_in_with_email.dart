import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';

class SignInWithEmail {
  final AuthRepository repository;

  SignInWithEmail(this.repository);

  Future<LoginResult> call({
    required String company,
    required String email,
    required String password,
  }) async {
    //realziar o login
    final result = await repository.signInWithEmail(
      company: company,
      email: email,
      password: password,
    );

    return result;
  }
}
