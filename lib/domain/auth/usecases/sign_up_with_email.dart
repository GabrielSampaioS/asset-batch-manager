import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';

class SignUpWithEmail {
  final AuthRepository repository;

  SignUpWithEmail(this.repository);

  Future<LoginResult> call({
    required String company,
    required String email,
    required String password,
  }) async {
    final result = await repository.signUpWithEmail(
      company: company,
      email: email,
      password: password,
    );


    return result;
  }
}
