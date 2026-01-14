// todo retornar AuthResult no lugar da string
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/domain/enums/auth_provider.dart';

abstract class AuthRepository {
  Future<LoginResult> signInWithEmail({
    required String company,
    required String email,
    required String password,
  });

  Future<LoginResult> signUpWithEmail({
    required String company,
    required String email,
    required String password,
  });

  Future<String> signInWithProvider(AuthProvider provider);

  Future<LoginResult> recoverPassword({required String email});

  Future<String> signOut();
}
