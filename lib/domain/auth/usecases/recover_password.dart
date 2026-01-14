import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';

class RecoverPassword {
  final AuthRepository repository;

  RecoverPassword(this.repository);

  Future<LoginResult> call({required String email}) async {
    final result = await repository.recoverPassword(email: email);

    return result;
  }
}
