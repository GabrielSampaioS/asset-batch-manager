import 'package:db_projeto/app/factories/batch_factory.dart';
import 'package:db_projeto/domain/enums/asset_status_rules.dart';
import 'package:db_projeto/presentation/extensions/status_type_ui.dart';
import 'package:db_projeto/presentation/components/show_snack_bar.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:db_projeto/application/batch_form/batch_form_controller.dart';
import 'package:db_projeto/presentation/extensions/asset_type_ui.dart';

import 'widgets/batch_items_list.dart';

class BatchFormScreen extends StatefulWidget {
  final AssetType assetType;

  const BatchFormScreen({super.key, required this.assetType});

  @override
  State<BatchFormScreen> createState() => _BatchFormScreenState();
}

class _BatchFormScreenState extends State<BatchFormScreen> {
  late final BatchFormController controller;

  @override
  void initState() {
    super.initState();
    controller = BatchFactory.create();
  }

  @override
  void dispose() {
    controller.disposeController();
    super.dispose();
  }

  Future<void> _scanQrAndAddItem() async {
    try {
      await controller.addItemFromQr();
    } catch (e) {
      if (!context.mounted) return;

      final msg = (e is StateError && e.message == 'DUPLICATE_ITEM')
          ? 'Este item já foi adicionado ao lote.'
          : 'Erro ao ler QR Code';

      /*caffoldMessenger.of(context).*/
      showSnackBar(context: context, mensagem: msg);
    }
  }

  Future<void> _saveBatch() async {
    try {
      await controller.submit(widget.assetType);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Lançamento registrado. Será sincronizado automaticamente.',
          ),
        ),
      );

      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;

      showSnackBar(
        context: (context),
        mensagem: 'Erro ao registrar lançamento',
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    String assetTypeTitle = widget.assetType.title;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final itemsCount = controller.items.length;
        return Scaffold(
          appBar: AppBar(
            elevation: 2,
            toolbarHeight: 56,

            backgroundColor: theme.colorScheme.secondary,
            title: Text(assetTypeTitle, style: theme.textTheme.headlineMedium),
          ),
          floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,

          floatingActionButton: FloatingActionButton(
            onPressed: _scanQrAndAddItem,

            backgroundColor: theme.colorScheme.primary,
            foregroundColor: theme.colorScheme.onPrimary,
            elevation: 2,

            child: const Icon(Icons.qr_code_scanner),
          ),

          body: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Itens ($itemsCount)',

                        style: theme.textTheme.titleSmall,
                      ),

                      const Spacer(),

                      SizedBox(
                        width: 180,
                        child: DropdownButtonFormField<StatusType>(
                          initialValue: controller.selectedStatus,
                          isDense: true,

                          decoration: const InputDecoration(
                            labelText: 'Status',
                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 10,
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

                  Align(
                    alignment: Alignment.bottomLeft,
                    child: IntrinsicWidth(
                      child: ElevatedButton.icon(
                        onPressed: controller.isSubmitting ? null : _saveBatch,

                        icon: controller.isSubmitting
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : const Icon(Icons.send),

                        label: Text(
                          controller.isSubmitting ? 'Enviando...' : 'Enviar',
                          style: theme.textTheme.labelLarge,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
