import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/domain/auth/usecases/recover_password.dart';
import 'package:db_projeto/domain/auth/usecases/sign_in_with_email.dart';
import 'package:db_projeto/domain/auth/usecases/sign_in_with_google.dart';
import 'package:db_projeto/domain/auth/usecases/sign_out.dart';
import 'package:db_projeto/domain/auth/usecases/sign_up_with_email.dart';

class AuthController {
  //User case
  final SignInWithEmail signInWithEmail;
  final SignUpWithEmail signUpWithEmail;
  final RecoverPassword recoverPassword;
  final SignInWithGoogle signInWithGoogle;
  final SignOut signOut;

  AuthController({
    required this.signInWithEmail,
    required this.signUpWithEmail,
    required this.recoverPassword,
    required this.signInWithGoogle,
    required this.signOut,
  });

  Future<LoginResult> loginWithGoogle() {
    return signInWithGoogle();
  }

  Future<LoginResult> register({
    required String company,
    required String email,
    required String password,
  }) {
    return signUpWithEmail(company: company, email: email, password: password);
  }

  Future<LoginResult> loginWithEmail({
    required String company,
    required String email,
    required String password,
  }) {
    return signInWithEmail(company: company, email: email, password: password);
  }

  Future<LoginResult> recover({required String email}) {
    return recoverPassword(email: email);
  }

  Future<LoginResult> logout() {
    return signOut();
  }
}
