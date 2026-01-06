import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';
import 'package:db_projeto/ui/components/brand_header.dart';
import 'package:db_projeto/ui/components/divider_with_text.dart';
import 'package:db_projeto/ui/components/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:db_projeto/main.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  final AuthController authController = AuthController(
    authRepository: FirebaseAuthRepository(),
    authProvider: authService,
  );

  bool _obscurePassword = true;

  @override
  void dispose() {
    super.dispose();
    _emailController.dispose();
    _passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),

          child: SizedBox(
            child: ListView(
              children: [
                Brandheader(),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          authController.loginWithGoogle().then((
                            LoginResult result,
                          ) {
                            if (!context.mounted) return;

                            switch (result) {
                              case LoginSuccess():
                                break;
                              case LoginError(:final message):
                                showSnackBar(
                                  context: context,
                                  mensagem: message,
                                );
                            }
                          });
                        },
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color(0xFF032B3A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        icon: SvgPicture.asset(
                          "assets/icons/google-color-svgrepo-com.svg",
                          width: 24,
                          height: 24,
                        ),
                        label: const Text(""),
                      ),
                    ),

                    const SizedBox(width: 12),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Color(0xFF032B3A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        icon: SvgPicture.asset(
                          "assets/icons/microsoft-svgrepo-com.svg",
                          width: 24,
                          height: 24,
                        ),
                        label: const Text(""),
                      ),
                    ),
                    const SizedBox(width: 12),

                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => context.pushNamed('login-sso'),
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Color(0xFF032B3A),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                        child: Text(
                          "SSO",
                          style: theme.textTheme.headlineMedium,
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                  ],
                ),

                const SizedBox(height: 24),
                DividerWithText(text: 'Ou'),
                const SizedBox(height: 24),

                //Login sem provedor
                Text(
                  'Faça login para continuar',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                // Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Digite seu email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 16),

                // Senha
                TextField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  decoration: InputDecoration(
                    labelText: 'Senha',
                    hintText: 'Digite sua senha',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscurePassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscurePassword = !_obscurePassword;
                        });
                      },
                    ),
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
                  onPressed: () {
                    authController.signInWithEmail(
                      email: _emailController.text,
                      password: _passwordController.text,
                    ) /*
                        .then((LoginResult result) {
                          if (!context.mounted) return;

                          switch (result) {
                            case LoginError(:final message):
                              showSnackBar(context: context, mensagem: message);
                            case LoginSuccess():
                              print('Erro inesperado');
                              throw UnimplementedError();
                          }
                        })*/;
                  },
                  child: Text('Entrar', style: theme.textTheme.headlineMedium),
                ),
                const SizedBox(height: 8),

                TextButton(
                  onPressed: () => context.pushNamed('forgot-password'),
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    foregroundColor: const Color(0xFF032B3A),
                  ),

                  child: Text(
                    "Esqueci minha senha",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),

                TextButton(
                  onPressed: () => context.pushNamed('register'),
                  style: TextButton.styleFrom(
                    minimumSize: Size.zero,
                    tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    foregroundColor: const Color(0xFF032B3A),
                  ),

                  child: Text(
                    "Criar conta com E-mail",
                    style: theme.textTheme.bodyMedium?.copyWith(
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
