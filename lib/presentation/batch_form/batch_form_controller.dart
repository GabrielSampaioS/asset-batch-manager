import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:uuid/uuid.dart';
import '../../data/batch/batch_repository.dart';


class BatchFormController {
  final BatchRepository repository;

  BatchFormController({required this.repository});

  final String responsible = "Gabriel";
  final String companyId = "ACHE";
  final DateTime createdAt = DateTime.now();

  final List<BatchItems> items = [];
  StatusType? selectedStatus;

  void addItem(BatchItems item) => items.add(item);
  void removeItemAt(int index) => items.removeAt(index);

  Batch buildBatch(AssetType assetType) {
    final batchId = const Uuid().v1();
    return Batch(
      id: batchId,
      assetType: assetType.name,
      companyId: companyId,
      createdAt: Timestamp.fromDate(createdAt),
      failedItems: 0,
      processedItems: 0,
      requestedBy: responsible,
      status: selectedStatus?.name ?? "Erro",
      totalItems: items.length,
    );
  }

  Future<void> save(AssetType assetType) async {
    if (items.isEmpty) {
      throw StateError("EMPTY_ITEMS");
    }
    final batch = buildBatch(assetType);
    await repository.saveBatch(batch: batch, items: items);
  }
}
