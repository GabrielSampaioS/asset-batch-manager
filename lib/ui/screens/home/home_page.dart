import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';
import 'package:db_projeto/domain/auth/login_result.dart';
import 'package:db_projeto/ui/components/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/controller/extensions/asset_type_ui.dart';
import 'package:db_projeto/ui/components/module_card.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final AuthController authController = AuthController(
    FirebaseAuthRepository(),
  );

  @override
  Widget build(BuildContext context) {
    final assetTypes = AssetType.values;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        elevation: 2,

        backgroundColor: theme.colorScheme.secondary,

        toolbarHeight: 56,
        automaticallyImplyLeading: false,

        leading: Tooltip(
          message: 'Configurações',
          child: SvgPicture.asset(
            'assets/icons/logotipo_B.svg',
            height: 38,

            colorFilter: ColorFilter.mode(
              theme.colorScheme.onPrimary,
              BlendMode.srcIn,
            ),
          ),
        ),

        title: Text('Categorias', style: theme.textTheme.headlineMedium),
        actions: [
          IconButton(
            tooltip: "Sair",
            onPressed: () =>
                authController.signOut().then((LoginResult result) {
                  if (!context.mounted) return;

                  switch (result) {
                    case LoginSuccess():
                      context.goNamed('login');
                    case LoginError(:final message):
                      showSnackBar(context: context, mensagem: message);
                  }
                }),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 20),
        child: GridView.builder(
          itemCount: assetTypes.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 3,
          ),
          itemBuilder: (context, index) {
            final assetType = assetTypes[index];

            return ModuleCard(
              title: assetType.title,
              iconPath: assetType.iconPath,
              onTap: () {
                context.push('/batch/${assetType.name}');
              },
            );
          },
        ),
      ),
    );
  }
}
