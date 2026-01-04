abstract class AuthRepository {
  Future<bool> signInWithGoogle();
  Future<bool> signInWithMicrosoft();
  Future<bool> signInWithSSO();
}
