import 'package:db_projeto/domain/enums/asset_status_rules.dart';
import 'package:db_projeto/domain/enums/status_type_ui.dart';
import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:db_projeto/data/batch/firestore_batch_repository.dart';
import 'package:db_projeto/data/qr_scanner/mobile_scanner_qr_repository.dart';
import 'package:db_projeto/domain/usecases/scan_qr_and_create_batch_items.dart';
import 'package:db_projeto/controller/batch_form/batch_form_controller.dart';
import 'package:db_projeto/controller/extensions/asset_type_ui.dart';
import 'widgets/batch_header_card.dart';
import 'widgets/batch_items_list.dart';

class BatchFormScreen extends StatefulWidget {
  final AssetType assetType;

  const BatchFormScreen({super.key, required this.assetType});

  @override
  State<BatchFormScreen> createState() => _BatchFormScreenState();
}

class _BatchFormScreenState extends State<BatchFormScreen> {
  late final BatchFormController controller = BatchFormController(
    repository: FirestoreBatchRepository(FirebaseFirestore.instance),
    scanQrAndCreateBatchItems: ScanQrAndCreateBatchItems(
      MobileScannerQrRepository(),
    ),
  );

  Future<void> _scanQrAndAddItem() async {
    await controller.addItemFromQr();
    if (!mounted) return;
    setState(() {});
  }

  Future<void> _saveBatch() async {
    try {
      await controller.save(widget.assetType);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lançamento salvo com sucesso')),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      final msg = (e is StateError && e.message == 'EMPTY_ITEMS')
          ? 'Adicione ao menos 1 item antes de salvar.'
          : 'Erro ao salvar: $e';

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final itemsCount = controller.items.length;

    return Scaffold(
      floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

      floatingActionButton: FloatingActionButton(
        onPressed: _scanQrAndAddItem,
        backgroundColor: const Color(0xFF0a8ec7),
        elevation: 2,
        child: const Icon(Icons.qr_code_scanner, color: Colors.black),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Cabeçalho do lote
              BatchHeaderCard(
                assetTypeTitle: widget.assetType.title,
                createdAt: controller.createdAt,
                responsible: controller.responsible,
              ),

              const SizedBox(height: 20),

              /// Linha de controle
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    'Itens ($itemsCount)',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),

                  const Spacer(),

                  SizedBox(
                    width: 180,
                    child: DropdownButtonFormField<StatusType>(
                      value: controller.selectedStatus,
                      isDense: true,
                      decoration: InputDecoration(
                        labelText: 'Status',
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 10,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      items: widget.assetType.allowedStatus.map((status) {
                        return DropdownMenuItem(
                          value: status,
                          child: Text(
                            status.label,
                            style: theme.textTheme.bodySmall,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        setState(() {
                          controller.selectedStatus = value;
                        });
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// Lista de itens
              Expanded(
                child: BatchItemsList(
                  items: controller.items,
                  onRemove: (index) {
                    setState(() => controller.removeItemAt(index));
                  },
                ),
              ),
              Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(elevation: 2),

                onPressed: _saveBatch,
                icon: const Icon(Icons.send, color: Color(0xFF0a8ec7)),
                label: const Text(
                  'Enviar',
                  style: TextStyle(color: Color(0xFF0a8ec7)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
