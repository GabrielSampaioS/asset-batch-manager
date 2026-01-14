import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/domain/batch/usecases/save_batch.dart';
import 'package:db_projeto/domain/batch/entities/batch_item.dart';
import 'package:db_projeto/main.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';
import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:db_projeto/domain/qr_scanner/usercases/scan_qr_and_create_batch_item.dart';
import 'package:db_projeto/domain/qr_scanner/scanner_input.dart';

class BatchFormController extends ChangeNotifier {
  final SaveBatch saveBatch;
  final ScanQrAndCreateBatchItem scanQrAndCreateBatchItem;

  BatchFormController({
    required this.saveBatch,
    required this.scanQrAndCreateBatchItem,
  });

  // =====================
  // Estado da tela
  // =====================
  bool isSubmitting = false;
  final DateTime createdAt = DateTime.now();
  final List<BatchItems> items = [];
  StatusType? selectedStatus;

  // =====================
  // Private helpers
  // =====================
  void _validateNotDuplicate(String code) {
    if (items.any((item) => item.assetCode == code)) {
      print("duplicaod");
      throw StateError('DUPLICATE_ITEM');
    }
  }

  void _addItemToList(BatchItem domainItem) {
    items.add(_mapToBatchItem(domainItem));
  }

  BatchItems _mapToBatchItem(BatchItem domainItem) {
    return BatchItems(
      id: const Uuid().v1(),
      assetCode: domainItem.code,
      errorReason: 'NoError',
      validationStatus: 'NoValidationYet',
    );
  }

  Batch _buildBatch(AssetType assetType) {
    return Batch(
      id: const Uuid().v1(),
      assetType: assetType.name,
      companyId: authService.companyDomain,
      //TODO: timestamp é firebase
      createdAt: Timestamp.fromDate(createdAt),
      requestedBy: authService.email,
      status: selectedStatus!.name,
      totalItems: items.length,
      processedItems: 0,
      failedItems: 0,
    );
  }

  // =====================
  // UI actions
  // =====================

  void removeItemAt(int index) {
    items.removeAt(index);
    notifyListeners();
  }

  Future<void> submit(AssetType assetType) async {
    if (isSubmitting) return;

    isSubmitting = true;
    try {
      final batch = _buildBatch(assetType);
      await saveBatch(batch: batch, items: items);
    } finally {
      isSubmitting = false;
    }
  }

  // =====================
  // ZEBRA
  // =====================
  Future<void> addItemFromCode(String code) async {
    _validateNotDuplicate(code);
    final domainItem = BatchItem(code: code);
    _addItemToList(domainItem);
    notifyListeners();
  }

  final List<ScannerInput> _disposables = [];

  void registerDisposable(ScannerInput disposable) {
    _disposables.add(disposable);
  }

  Future<void> disposeController() async {
    for (final d in _disposables) {
      await d.dispose();
    }
    _disposables.clear();
  }

  // =====================
  // Camerâ padrão
  // =====================
  Future<void> addItemFromQr() async {
    final domainItem = await scanQrAndCreateBatchItem();

    _validateNotDuplicate(domainItem!.code);
    _addItemToList(domainItem);
    notifyListeners();
  }
}
