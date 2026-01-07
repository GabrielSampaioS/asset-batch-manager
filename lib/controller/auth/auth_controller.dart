import 'package:db_projeto/domain/entities/auth_provider_service.dart';
import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';

class AuthController {
  final AuthRepository authRepository;
  final AuthProviderService authProvider;

  AuthController({required this.authRepository, required this.authProvider});

  Future<LoginResult> loginWithGoogle() async {
    final error = await authRepository.signInWithGoogle();

    if (error != null) {
      return LoginError(error);
    }

    return const LoginSuccess();
  }

  Future<LoginResult> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    final error = await authRepository.signUpWithEmail(
      email: email,
      password: password,
    );

    if (error != null) {
      return LoginError(error);
    }
    return const LoginSuccess();
  }

  Future<LoginResult> signInWithEmail({
    required String email,
    required String password,
  }) async {
    final error = await authRepository.signInWithEmail(
      email: email,
      password: password,
    );
    if (error != null) {
      return LoginError(error);
    }
    return const LoginSuccess();
  }

  Future<LoginResult> recoverPassword({required String email}) async {
    final error = await authRepository.recoverPassword(email: email);

    if (error != null) {
      return LoginError(error);
    }
    return LoginSuccess();
  }

  Future<LoginResult> signOut() async {
    final error = await authRepository.signOut();

    if (error != null) {
      return LoginError(error);
    }
    return LoginSuccess();
  }
}
