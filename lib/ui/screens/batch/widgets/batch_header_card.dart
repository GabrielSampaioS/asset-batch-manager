import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class BatchHeaderCard extends StatelessWidget {
  final String assetTypeTitle;
  final DateTime createdAt;
  final String responsible;

  const BatchHeaderCard({
    super.key,
    required this.assetTypeTitle,
    required this.createdAt,
    required this.responsible,
  });

  @override
  Widget build(BuildContext context) {
    final df = DateFormat('dd/MM/yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 0),
      child: SizedBox(
        width: double.infinity,

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              assetTypeTitle,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text("Criado em: ${df.format(createdAt)}"),
            const SizedBox(height: 6),
            Text("Responsável: $responsible"),
          ],
        ),
      ),
    );
  }
}
