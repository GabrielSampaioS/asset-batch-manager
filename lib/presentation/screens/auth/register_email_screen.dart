import 'package:db_projeto/app/factories/auth_factory.dart';
import 'package:db_projeto/application/auth/auth_controller.dart';
import 'package:db_projeto/domain/auth/result_sealed/login_result.dart';
import 'package:db_projeto/main.dart';
import 'package:db_projeto/presentation/components/brand_header.dart';
import 'package:db_projeto/presentation/components/inputs/company_input.dart';
import 'package:db_projeto/presentation/components/inputs/confirm_password_input.dart';
import 'package:db_projeto/presentation/components/inputs/email_input.dart';
import 'package:db_projeto/presentation/components/inputs/password_input.dart';
import 'package:db_projeto/presentation/components/show_snack_bar.dart';
import 'package:db_projeto/presentation/screens/auth/login_error_mapper.dart';
import 'package:flutter/material.dart';

class RegisterEmailScreen extends StatefulWidget {
  const RegisterEmailScreen({super.key});

  @override
  State<RegisterEmailScreen> createState() => _RegisterEmailScreenState();
}

class _RegisterEmailScreenState extends State<RegisterEmailScreen> {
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
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  bool _isLoading = false;

  Future<void> _onRegister() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final result = await authController.register(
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
                  controller: _companyController,
                  keyboardType: TextInputType.emailAddress,

                  validator: validateCompany,

                  decoration: const InputDecoration(
                    labelText: 'Empresa',
                    hintText: 'Digite o nome da empresa',
                    prefixIcon: Icon(Icons.business_outlined),
                  ),
                ),
                const SizedBox(height: 16),
                //email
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
                const SizedBox(height: 16),
                // Sonha confirme
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText: _obscureConfirmPassword,

                  validator: (value) => validateConfirmPassword(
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

                // Botão login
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
