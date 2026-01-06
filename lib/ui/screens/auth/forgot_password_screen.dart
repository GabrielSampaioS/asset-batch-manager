import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';
import 'package:db_projeto/main.dart';
import 'package:db_projeto/ui/components/brand_header.dart';
import 'package:db_projeto/ui/components/show_snack_bar.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final _emailController = TextEditingController();

  final AuthController authController = AuthController(
    authRepository: FirebaseAuthRepository(),
    authProvider: authService,
  );

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: SizedBox(
            child: ListView(
              children: [
                Brandheader(),

                Text(
                  'Recuperação de senha',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Digite seu email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),

                const SizedBox(height: 32),

                // Botão
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: const Color(0xFF032B3A),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  onPressed: () => {
                    authController
                        .recoverPassword(email: _emailController.text)
                        .then((LoginResult result) {
                          if (!context.mounted) return;

                          switch (result) {
                            case LoginSuccess():
                              showSnackBar(
                                context: context,
                                mensagem: "Email de redefinição encaminhando",
                              );
                            case LoginError(:final message):
                              showSnackBar(context: context, mensagem: message);
                          }
                        }),
                  },
                  child: Text(
                    'Recuperar senha',
                    style: theme.textTheme.headlineMedium,
                  ),
                ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
