import 'package:db_projeto/domain/auth/auth_repository.dart';

class AuthController {
  final AuthRepository authRepository;

  AuthController(this.authRepository);

  Future<bool> loginWithGoogle() async {
    return await authRepository.signInWithGoogle();
  }
}
