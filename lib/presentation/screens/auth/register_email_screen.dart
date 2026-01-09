import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';
import 'package:db_projeto/main.dart';
import 'package:db_projeto/presentation/components/brand_header.dart';
import 'package:db_projeto/presentation/components/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterEmailScreen extends StatefulWidget {
  const RegisterEmailScreen({super.key});

  @override
  State<RegisterEmailScreen> createState() => _RegisterEmailScreenState();
}

class _RegisterEmailScreenState extends State<RegisterEmailScreen> {
  // TODO: Remover criação do AuthController das telas.
  // Injetar AuthController via construtor (ex: routes ou main)
  // para reduzir acoplamento da UI com implementações concretas.
  // TODAS as telas estão nesse formato

  final AuthController authController = AuthController(
    authRepository: FirebaseAuthRepository(),
    authProvider: authService,
  );

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  //Regras validar no UX
  String? _validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe um e-mail';
    }
    if (!value.contains('@')) {
      return 'E-mail inválido';
    }
    return null;
  }

  String? _validatePassord(String? value) {
    if (value == null || value.isEmpty) {
      return 'Informe uma senha';
    }

    if (value.length < 6) {
      return 'A senha deve conter no mínimo 6 caracteres';
    }

    return null;
  }

  String? _validateConfirmPassword(String? password, String? passwordConfirm) {
    if (password != passwordConfirm) {
      return 'As senhas não coincidem';
    }
    return null;
  }

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final result = await authController.signUpWithEmail(
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!context.mounted) return;

    setState(() {
      _isLoading = false;
    });

    switch (result) {
      case LoginError(:final message):
        showSnackBar(context: context, mensagem: message);
      case LoginSuccess():
        context.goNamed('/auth/home');
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Form(
            key: _formKey,
            child: ListView(
              children: [
                Brandheader(),
                Text(
                  'Crie uma conta',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),

                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,

                  validator: _validateEmail,

                  decoration: const InputDecoration(
                    labelText: 'Email',
                    hintText: 'Digite seu email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                ),
                const SizedBox(height: 16),

                // Senha
                TextFormField(
                  controller: _passwordController,
                  obscureText: _obscurePassword,
                  validator: _validatePassord,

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
                const SizedBox(height: 16),

                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,

                  validator: (value) => _validateConfirmPassword(
                    _passwordController.text,
                    _confirmPasswordController.text,
                  ),

                  decoration: InputDecoration(
                    labelText: 'Confirme a sua senha',
                    hintText: 'Digite sua senha',
                    prefixIcon: const Icon(Icons.lock_outlined),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _obscureConfirmPassword
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _obscureConfirmPassword = !_obscureConfirmPassword;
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
                  onPressed: _isLoading ? null : _onRegister,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : Text(
                          'Cadastrar',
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
