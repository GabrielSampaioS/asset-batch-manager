import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:db_projeto/domain/auth/name_from_email.dart';

class AuthProviderService extends ChangeNotifier {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  StreamSubscription<User?>? _sub;

  AuthSession? _session;

  bool get isAuthenticated => _session != null;
  String get email => _session?.email ?? '';
  String get companyDomain => _session?.companyDomain ?? '';
  String get displayName => _session?.displayName ?? '';
  AuthSession? get session => _session;

  AuthProviderService() {
    _listenAuthChanges();
  }

  void _listenAuthChanges() {
    _sub = _firebaseAuth.authStateChanges().listen((user) {
      if (user == null) {
        _session = null;
      } else {
        _session = AuthSession(
          userId: user.uid,
          email: user.email ?? '',
          companyDomain: companyDomainFromEmail(user.email ?? ''),
          displayName: user.displayName ?? nameFromEmail(user.email ?? ''),
        );
      }
      notifyListeners();
    });
  }

  @override
  void dispose() {
    _sub?.cancel();
    super.dispose();
  }
}

//todo: separar a class em outro arquivo

class AuthSession {
  final String userId;
  final String email;
  final String companyDomain;
  final String displayName;

  const AuthSession({
    required this.userId,
    required this.email,
    required this.companyDomain,
    required this.displayName,
  });
}
