import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/domain/auth/auth_repository.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/domain/auth/entities/auth_provider_service.dart';
import 'package:db_projeto/domain/enums/auth_provider.dart';
import 'package:firebase_auth/firebase_auth.dart' hide AuthProvider;
import 'package:google_sign_in/google_sign_in.dart';
import 'package:db_projeto/domain/auth/name_from_email.dart';

class FirebaseAuthRepository implements AuthRepository {
  final FirebaseAuth _firebaseAuth;
  final FirebaseFirestore _firestore;

  FirebaseAuthRepository(
    AuthProviderService authProvider, {
    FirebaseAuth? firebaseAuth,
    FirebaseFirestore? firestore,
  }) : _firebaseAuth = firebaseAuth ?? FirebaseAuth.instance,
       _firestore = firestore ?? FirebaseFirestore.instance;

  // =========================
  // SIGN UP - OK
  // =========================
  @override
  Future<LoginResult> signUpWithEmail({
    required String company,
    required String email,
    required String password,
  }) async {
    //validar empresa + dominio
    final accessResult = await validateCompanyAndEmail(
      companyId: company,
      email: email,
    );

    switch (accessResult) {
      case CompanyNotFound():
        return const CompanyNotFound();

      case CompanyDomainNotAllowed():
        return const CompanyDomainNotAllowed();

      case CompanyMisconfigured():
        return const CompanyMisconfigured();

      case CompanyAcessAlowed():
        break;
    }

    // Criar user

    try {
      final userCredential = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      final name = nameFromEmail(email);
      await userCredential.user?.updateDisplayName(name);

      return const LoginSuccess();
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'email-already-in-use':
          return const EmailInUse();
        case 'weak-password':
          return const WeakPassword();
        default:
          return const UnknownAuthError();
      }
    }
  }

  // =========================
  // SIGN IN (EMAIL) - OK
  // =========================
  @override
  Future<LoginResult> signInWithEmail({
    required String company,
    required String email,
    required String password,
  }) async {
    // Valida empresa + domínio
    final accessResult = await validateCompanyAndEmail(
      companyId: company,
      email: email,
    );

    switch (accessResult) {
      case CompanyNotFound():
        return const CompanyNotFound();

      case CompanyDomainNotAllowed():
        return const CompanyDomainNotAllowed();

      case CompanyMisconfigured():
        return const CompanyMisconfigured();

      case CompanyAcessAlowed():
        break;
    }

    // Login Firebase
    try {
      await _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return const LoginSuccess();
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          return const InvalidEmail();
        case 'user-not-found':
          return const UserNotFound();
        case 'wrong-password':
          return const WrongPassword();
        case 'invalid-credential':
          return const InvalidCredential();
        default:
          return const UnknownAuthError();
      }
    }
  }

  // =========================
  // SIGN IN WITH PROVIDER
  // =========================
  @override
  Future<String> signInWithProvider(AuthProvider provider) async {
    if (provider == AuthProvider.google) {
      final GoogleSignIn googleSignIn = GoogleSignIn.instance;

      try {
        await googleSignIn.initialize();

        final GoogleSignInAccount user = await googleSignIn.authenticate();

        final GoogleSignInAuthentication auth = user.authentication;

        final credential = GoogleAuthProvider.credential(idToken: auth.idToken);

        await _firebaseAuth.signInWithCredential(credential);
        return 'null';
      } on FirebaseAuthException catch (e) {
        switch (e.code) {
          case 'email-already-in-use':
            return 'Email já em uso';
          case 'weak-password':
            return 'Senha fraca';
          default:
            return e.code;
        }
      }
    }

    throw UnimplementedError();
  }

  // =========================
  // RECOVER PASSWORD
  // =========================
  @override
  Future<LoginResult> recoverPassword({required String email}) async {
    try {
      await _firebaseAuth.sendPasswordResetEmail(email: email);
      return RecoverPasswordSuccess();
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case 'invalid-email':
          return const InvalidEmail();
        case 'user-not-found':
          return const UserNotFound();
        default:
          return const UnknownAuthError();
      }
    }
  }

  // =========================
  // SIGN OUT
  // =========================
  @override
  Future<String> signOut() async {
    try {
      await _firebaseAuth.signOut();
      return 'null';
    } on FirebaseAuthException catch (e) {
      return e.code;
    }
  }

  // =========================
  // COMPANY VALIDATION
  // =========================
  Future<CompanyError> validateCompanyAndEmail({
    required String companyId,
    required String email,
  }) async {
    try {
      final doc = await _firestore
          .collection('companies')
          .doc(companyId.toLowerCase())
          .get();

      if (!doc.exists) {
        return const CompanyNotFound();
      }

      final data = doc.data();
      if (data == null || !data.containsKey('allowedDomains')) {
        return const CompanyMisconfigured();
      }

      final allowedDomains = List<String>.from(data['allowedDomains']);

      final emailDomain = email.split('@').last.toLowerCase();

      final allowed = allowedDomains.any(
        (domain) => domain.toLowerCase() == emailDomain,
      );

      if (!allowed) {
        return const CompanyDomainNotAllowed();
      }

      //aqui aqui
      return const CompanyAcessAlowed();
    } catch (_) {
      return const CompanyMisconfigured();
    }
  }
}
