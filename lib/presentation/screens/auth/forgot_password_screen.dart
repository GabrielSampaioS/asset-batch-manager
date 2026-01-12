import 'package:db_projeto/app/factories/auth_factory.dart';
import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/domain/auth/login_result.dart';
import 'package:db_projeto/main.dart';
import 'package:db_projeto/presentation/components/brand_header.dart';
import 'package:db_projeto/presentation/components/show_snack_bar.dart';
import 'package:flutter/material.dart';

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  late final AuthController authController;
  @override
  void initState() {
    super.initState();
    authController = AuthFactory.create(authService);
  }

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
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

  Future<void> _onRecoverPassword() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isLoading = true;
    });

    final result = await authController.recoverPassword(
      email: _emailController.text,
    );

    if (!context.mounted) return;
    setState(() {
      _isLoading = false;
    });

    switch (result) {
      case LoginSuccess():
        showSnackBar(
          context: context,
          mensagem: "Email de redefinição encaminhando",
        );
      case LoginError(:final message):
        showSnackBar(context: context, mensagem: message);
    }
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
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

                Form(
                  key: _formKey,
                  child: Column(
                    children: [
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
                        onPressed: _isLoading ? null : _onRecoverPassword,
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
                                'Recuperar senha',
                                style: theme.textTheme.headlineMedium,
                              ),
                      ),
                    ],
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
