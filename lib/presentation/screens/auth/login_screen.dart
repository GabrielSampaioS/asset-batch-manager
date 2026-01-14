import 'package:db_projeto/app/factories/auth_factory.dart';
import 'package:db_projeto/application/auth/auth_controller.dart';

import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/main.dart';

import 'package:db_projeto/presentation/components/brand_header.dart';
import 'package:db_projeto/presentation/components/divider_with_text.dart';
import 'package:db_projeto/presentation/components/inputs/company_input.dart';
import 'package:db_projeto/presentation/components/inputs/email_input.dart';
import 'package:db_projeto/presentation/components/inputs/password_input.dart';
import 'package:db_projeto/presentation/components/show_snack_bar.dart';
import 'package:db_projeto/presentation/screens/auth/login_error_mapper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  late final AuthController authController;

  @override
  void initState() {
    super.initState();
    authController = AuthFactory.create(authService);
  }

  final _formKey = GlobalKey<FormState>();
  final _companyController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _isLoading = false;

  Future<void> _onLogin() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final result = await authController.loginWithEmail(
      company: _companyController.text,
      email: _emailController.text,
      password: _passwordController.text,
    );

    if (!context.mounted) return;

    setState(() {
      _isLoading = false;
    });

    switch (result) {
      case LoginSuccess():
        break;

      case LoginAuthError():
      case CompanyError():
      case RecoverPasswordResult():
        final message = mapLoginResultToMessage(result);
        showSnackBar(context: context, mensagem: message);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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

          child: SizedBox(
            child: ListView(
              children: [
                Brandheader(),
                //Login com provedor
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

                              case LoginAuthError():
                              case CompanyError():
                              case RecoverPasswordResult():
                                final message = mapLoginResultToMessage(result);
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

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      //Empresa
                      TextFormField(
                        controller: _companyController,
                        keyboardType: TextInputType.text,
                        validator: validateCompany,
                        decoration: const InputDecoration(
                          labelText: 'Empresa',
                          hintText: 'Digite o nome da empresa',
                          prefixIcon: Icon(Icons.business_outlined),
                        ),
                      ),
                      const SizedBox(height: 16),

                      // Email
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: validateEmail,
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
                        validator: validatePassword,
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
                        onPressed: _isLoading ? null : _onLogin,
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
                                'Entrar',
                                style: theme.textTheme.headlineMedium,
                              ),
                      ),
                    ],
                  ),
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
