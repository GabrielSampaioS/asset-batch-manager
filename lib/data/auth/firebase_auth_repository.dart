import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthRepository({
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Future<bool> signInWithGoogle() async {
    try {
      // 1. Inicializa
      await _googleSignIn.initialize();

      // 2. Inicia autenticação
      final GoogleSignInAccount user = await _googleSignIn.authenticate();

      // 3. Obtém tokens
      final GoogleSignInAuthentication auth = user.authentication;

      // 4. Cria credencial Firebase
      final credential = GoogleAuthProvider.credential(
        idToken: auth.idToken,
        //accessToken: auth.accessToken,
      );

      // 5. Login no Firebase
      await _firebaseAuth.signInWithCredential(credential);

      return true;
    } catch (e) {
      return false;
    }
  }

  @override
  Future<bool> signInWithMicrosoft() {
    // TODO: implement signInWithMicrosoft
    throw UnimplementedError();
  }

  @override
  Future<bool> signInWithSSO() {
    // TODO: implement signInWithSSO
    throw UnimplementedError();
  }
}
