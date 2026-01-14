import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';

class SignOut {
  final AuthRepository repository;

  SignOut(this.repository);

  Future<LoginResult> call() async {
    final error = await repository.signOut();

    //if (error == '' ) {
    //return LoginError(error);
    //}
    return LoginSuccess();
  }
}
