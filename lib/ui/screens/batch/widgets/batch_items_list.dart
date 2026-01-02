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
        return Dismissible(
          key: ValueKey(item.id),
          direction: DismissDirection.endToStart,
          background: Container(
            alignment: Alignment.centerRight,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            color: Colors.red,
            child: const Icon(Icons.delete, color: Colors.white),
          ),
          onDismissed: (direction) {
            onRemove(index);
          },
          child: ListTile(title: Text(item.assetCode)),

          confirmDismiss: (_) async {
            return await showDialog(
              context: context,
              builder: (context) => AlertDialog(
                title: Text("Remover item ${item.assetCode}"),
                content: const Text(
                  'Tem certeza que deseja remover este item?',
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(false),
                    child: const Text('Cancelar'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(true),
                    child: const Text('Remover'),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
