import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class RecoverPassword {
  final AuthRepository repository;

  RecoverPassword(this.repository);

  Future<LoginResult> call({required String email}) async {
    final error = await repository.recoverPassword(email: email);

    if (error != null) {
      return LoginError(error);
    }
    return LoginSuccess();
  }
}
