import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/domain/enums/auth_provider.dart';

class SignInWithGoogle {
  final AuthRepository repository;

  SignInWithGoogle(this.repository);

  Future<LoginResult> call() async {
    final error = await repository.signInWithProvider(AuthProvider.google);

    //   if (error != null) {
    //   return LoginError(error);
    //}

    return const LoginSuccess();
  }
}
