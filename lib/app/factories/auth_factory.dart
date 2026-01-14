import 'package:db_projeto/application/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';
import 'package:db_projeto/domain/auth/entities/auth_provider_service.dart';
import 'package:db_projeto/domain/auth/usecases/recover_password.dart';
import 'package:db_projeto/domain/auth/usecases/sign_in_with_email.dart';
import 'package:db_projeto/domain/auth/usecases/sign_in_with_google.dart';
import 'package:db_projeto/domain/auth/usecases/sign_out.dart';
import 'package:db_projeto/domain/auth/usecases/sign_up_with_email.dart';

class AuthFactory {
  static AuthController create(AuthProviderService authProvider) {
    final repository = FirebaseAuthRepository(authProvider);

    return AuthController(
      signInWithEmail: SignInWithEmail(repository),
      signUpWithEmail: SignUpWithEmail(repository),
      recoverPassword: RecoverPassword(repository),
      signInWithGoogle: SignInWithGoogle(repository),
      signOut: SignOut(repository),
    );
  }
}
