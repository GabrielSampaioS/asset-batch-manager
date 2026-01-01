import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

Future<BatchItems?> showAddBatchItemSheet(BuildContext context) {
  return showModalBottomSheet<BatchItems>(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (_) => const AddBatchItemSheet(),
  );
}

class AddBatchItemSheet extends StatefulWidget {
  const AddBatchItemSheet({super.key});

  @override
  State<AddBatchItemSheet> createState() => _AddBatchItemSheetState();
}

class _AddBatchItemSheetState extends State<AddBatchItemSheet> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() {
    final code = _controller.text.trim();
    if (code.isEmpty) return;

    final item = BatchItems(
      id: const Uuid().v1(),
      assetCode: code,
      errorReason: 'NoError',
      validationStatus: 'NoValidationYet',
    );

    if (Navigator.canPop(context)) {
      Navigator.pop(context, item);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: bottomPadding + 20,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Adicionar item",
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _controller,
            decoration: const InputDecoration(
              labelText: "Código do ativo (QR / assetCode)",
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              icon: const Icon(Icons.add),
              label: const Text("Adicionar"),
              onPressed: _submit,
            ),
          ),
        ],
      ),
    );
  }
}
