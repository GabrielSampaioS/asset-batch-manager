import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/main.dart';
import 'package:uuid/uuid.dart';

import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:db_projeto/domain/usecases/scan_qr_and_create_batch_item.dart';

import '../../domain/batch/batch_repository.dart';

class BatchFormController {
  final BatchRepository repository;
  final ScanQrAndCreateBatchItem scanQrAndCreateBatchItems;

  BatchFormController({
    required this.repository,
    required this.scanQrAndCreateBatchItems,
  });

  bool isSubmitting = false;

  final DateTime createdAt = DateTime.now();

  final List<BatchItems> items = [];
  StatusType? selectedStatus;

  bool hasItemWithCode(String code) {
    return items.any((item) => item.assetCode == code);
  }

  void addItem(BatchItems item) => items.add(item);

  void removeItemAt(int index) => items.removeAt(index);

  Future<void> addItemFromQr() async {
    final domainItem = await scanQrAndCreateBatchItems();

    if (hasItemWithCode(domainItem!.code)) {
      throw StateError('DUPLICATE_ITEM');
    }
    ;

    final model = BatchItems(
      id: const Uuid().v1(),
      assetCode: domainItem.code,
      errorReason: 'NoError',
      validationStatus: 'NoValidationYet',
    );

    items.add(model);
  }

  Batch buildBatch(AssetType assetType) {
    final batchId = const Uuid().v1();

    return Batch(
      id: batchId,
      assetType: assetType.name,
      companyId: authService.companyDomain,
      createdAt: Timestamp.fromDate(createdAt),
      failedItems: 0,
      processedItems: 0,
      requestedBy: authService.email,
      status: selectedStatus!.name, //Não pode ser vazio !
      totalItems: items.length,
    );
  }

  Future<void> save(AssetType assetType) async {
    if (isSubmitting) return;
    final batch = buildBatch(assetType);
    if (items.isEmpty) {
      throw StateError("EMPTY_ITEMS");
    }
    if (batch.status.isEmpty) {
      throw StateError("EMPTY_STATUS");
    }

    isSubmitting = true;
    try {
      await repository.saveBatch(batch: batch, items: items);
    } finally {
      isSubmitting = false;
    }
  }
}
