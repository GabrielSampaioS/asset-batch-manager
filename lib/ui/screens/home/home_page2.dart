import 'package:db_projeto/presentation/extensions/asset_type_ui.dart';
import 'package:db_projeto/ui/components/module_card.dart';
import 'package:db_projeto/ui/screens/batch/batch_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';

class MyHomePage2 extends StatelessWidget {
  const MyHomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    final assetTypes = AssetType.values;

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Categorias",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.builder(
                itemCount: assetTypes.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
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
          ],
        ),
      ),
    );
  }
}
