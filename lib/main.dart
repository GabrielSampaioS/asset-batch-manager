import 'package:db_projeto/app/app.dart';
import 'package:db_projeto/domain/auth/entities/auth_provider_service.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

//TODO Injeção de Dependência NÂO centralizada
final authService = AuthProviderService();

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}
