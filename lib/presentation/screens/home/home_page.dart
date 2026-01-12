import 'package:db_projeto/app/factories/auth_factory.dart';
import 'package:db_projeto/controller/auth/auth_controller.dart';
import 'package:db_projeto/data/auth/firebase_auth_repository.dart';

import 'package:db_projeto/main.dart';

import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/controller/extensions/asset_type_ui.dart';
import 'package:db_projeto/presentation/components/module_card.dart';
import 'package:flutter_svg/svg.dart';
import 'package:go_router/go_router.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late final AuthController authController;
  @override
  void initState() {
    super.initState();
    authController = AuthFactory.create(authService);
  }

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

        title: Text('Olá, ${authService.companyDomain}'),
        actions: [
          IconButton(
            tooltip: "Sair",
            onPressed: () => authController.signOut(),
            icon: const Icon(Icons.logout),
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          children: [
            UserAccountsDrawerHeader(
              decoration: BoxDecoration(color: theme.colorScheme.secondary),
              currentAccountPicture: CircleAvatar(
                backgroundColor: Colors.white,
              ),
              accountName: Text(authService.displayName),
              accountEmail: Text(authService.email),
            ),
          ],
        ),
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
