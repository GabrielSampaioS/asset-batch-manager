import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);

  Future<LoginResult> call() async {
    final error = await repository.signOut();

    if (error != null) {
      return LoginError(error);
    }
    return LoginSuccess();
  }
}
