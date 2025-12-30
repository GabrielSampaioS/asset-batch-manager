import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/data/batch/firestore_batch_repository.dart';
import 'package:db_projeto/domain/enums/asset_status_rules.dart';
import 'package:db_projeto/presentation/batch_form/batch_form_controller.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:db_projeto/domain/enums/status_type_ui.dart';
import 'package:db_projeto/presentation/extensions/asset_type_ui.dart';
import 'widgets/add_batch_item_sheet.dart';
import 'widgets/batch_header_card.dart';
import 'widgets/batch_items_list.dart';

class BatchFormScreen extends StatefulWidget {
  final AssetType assetType;
  const BatchFormScreen({super.key, required this.assetType});

  @override
  State<BatchFormScreen> createState() => _BatchFormScreenState();
}

class _BatchFormScreenState extends State<BatchFormScreen> {
  late final controller = BatchFormController(
    repository: FirestoreBatchRepository(FirebaseFirestore.instance),
  );

  Future<void> _openAddItemModal() async {
    final item = await showAddBatchItemSheet(context);
    if (item == null || !mounted) return;

    setState(() => controller.addItem(item));
  }

  Future<void> _saveBatch() async {
    try {
      await controller.save(widget.assetType);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Lançamento salvo com sucesso!")),
      );
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      final msg = (e is StateError && e.message == "EMPTY_ITEMS")
          ? "Adicione ao menos 1 item antes de salvar."
          : "Erro ao salvar: $e";

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final itemsCount = controller.items.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Novo Lançamento"),
        actions: [
          IconButton(
            tooltip: "Salvar",
            icon: const Icon(Icons.save),
            onPressed: _saveBatch,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddItemModal,
        icon: const Icon(Icons.qr_code_scanner),
        label: const Text("Adicionar item"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            BatchHeaderCard(
              assetTypeTitle: widget.assetType.title,
              createdAt: controller.createdAt,
              responsible: controller.responsible,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Text(
                  "Itens ($itemsCount)",
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: 75),
                Expanded(
                  child: DropdownButtonFormField<StatusType>(
                    initialValue: controller.selectedStatus,
                    decoration: const InputDecoration(
                      isDense: true,
                      labelText: "Status",
                      border: OutlineInputBorder(),
                    ),
                    items: widget.assetType.allowedStatus.map((status) {
                      return DropdownMenuItem(
                        value: status,
                        child: Text(status.label),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() {
                      controller.selectedStatus = value;
                    }),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: BatchItemsList(
                items: controller.items,
                onRemove: (i) => setState(() => controller.removeItemAt(i)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
