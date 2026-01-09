import 'package:db_projeto/presentation/components/brand_header.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class LoginSsoScreen extends StatefulWidget {
  const LoginSsoScreen({super.key});

  @override
  State<LoginSsoScreen> createState() => _LoginSsoScreenState();
}

class _LoginSsoScreenState extends State<LoginSsoScreen> {
  final _emailController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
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

                //Login SSO
                Text(
                  'Entre com Login único',
                  style: theme.textTheme.bodyMedium,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 8),
                // Email
                TextField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Insira seu e-mail corporativo',
                    hintText: 'Digite seu email',
                    prefixIcon: Icon(Icons.business),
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
                  onPressed: () => context.go('/home'),
                  child: Text(
                    'Continuar',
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
