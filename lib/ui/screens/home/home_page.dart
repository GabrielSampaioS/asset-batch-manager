import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/controller/extensions/asset_type_ui.dart';
import 'package:db_projeto/ui/components/module_card.dart';
import 'package:db_projeto/ui/screens/batch/batch_form_screen.dart';
import 'package:flutter_svg/svg.dart';

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final assetTypes = AssetType.values;

    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: const Color(0xFF0A8EC7),
        toolbarHeight: 56,
        automaticallyImplyLeading: false,

        title: Row(
          children: [
            SvgPicture.asset(
              'assets/icons/logotipo_B.svg',
              height: 38,
              colorFilter: ColorFilter.mode(Colors.white, BlendMode.srcIn),
            ),
            const SizedBox(width: 12),
            const Text(
              "Categorias",
              style: TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.white,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => {},
            icon: const Icon(Icons.settings, color: Colors.white),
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => BatchFormScreen(assetType: assetType),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
