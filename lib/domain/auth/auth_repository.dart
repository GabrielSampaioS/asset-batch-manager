abstract class AuthRepository {
  Future<String?> signInWithGoogle();
  Future<bool> signInWithMicrosoft();
  Future<bool> signInWithSSO();
  Future<String?> signUpWithEmail({
    required String email,
    required String password,
  });
  Future<String?> signInWithEmail({
    required String email,
    required String password,
  });
  Future<String?> recoverPassword({required String email});
  Future<String?> signOut();
}
