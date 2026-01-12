import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/entities/auth_provider_service.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:db_projeto/domain/auth/name_from_email.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final GoogleSignIn _googleSignIn;

  FirebaseAuthRepository(AuthProviderService authProvider, {
    FirebaseAuth? firebaseAuth,
    GoogleSignIn? googleSignIn,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _googleSignIn = googleSignIn ?? GoogleSignIn.instance;

  @override
  Future<String?> signInWithGoogle() async {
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
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "email-already-in-use":
          return "Email já em uso";
        case "weak-password":
          return "Senha fraca";
      }
      return e.code;
    }
    return null;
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

  @override
  Future<String?> signUpWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      UserCredential userCredential = await _firebaseAuth
          .createUserWithEmailAndPassword(email: email, password: password);

      String name = nameFromEmail(email);
      await userCredential.user!.updateDisplayName(name);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "email-already-in-use":
          return "Email já em uso";
        case "weak-password":
          return "Senha fraca";
      }
      return e.code;
    }

    return null;
  }

  @override
  Future<String?> signInWithEmail({
    required String email,
    required String password,
  }) async {
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "invalid-email":
          return "E-mail ivalido";
        case "user-not-found":
          return "E-mail não cadastrado";
        case "wrong-password":
          return "Senha incorreta";
      }
      return e.code;
    }
    return null;
  }

  @override
  Future<String?> recoverPassword({required String email}) async {
    try {
      _firebaseAuth.sendPasswordResetEmail(email: email);
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "auth/invalid-email":
          return "E-mail ivalido";
        case "auth/user-not-found":
          return "E-mail não cadastrado";
      }
      return e.code;
    }
    return null;
  }

  @override
  Future<String?> signOut() async {
    try {
      _firebaseAuth.signOut();
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
    return null;
  }
}
