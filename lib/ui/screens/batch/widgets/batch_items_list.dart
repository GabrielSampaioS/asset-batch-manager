import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:flutter/material.dart';

class BatchItemsList extends StatelessWidget {
  final List<BatchItems> items;
  final void Function(int index) onRemove;

  const BatchItemsList({
    super.key,
    required this.items,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return const Center(
        child: Text(
          "Nenhum item adicionado ainda.\nUse o botão abaixo para adicionar.",
          textAlign: TextAlign.center,
        ),
      );
    }

    return ListView.separated(
      itemCount: items.length,
      separatorBuilder: (_, _) => const Divider(height: 1),
      itemBuilder: (context, index) {
        final item = items[index];
        return ListTile(
          title: Text(item.assetCode),
          trailing: IconButton(
            icon: const Icon(Icons.disabled_by_default_outlined),
            onPressed: () => onRemove(index),
          ),
        );
      },
    );
  }
}
