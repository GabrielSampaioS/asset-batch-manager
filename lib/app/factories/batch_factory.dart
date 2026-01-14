import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/application/batch_form/batch_form_controller.dart';
import 'package:db_projeto/data/batch/firestore_batch_repository.dart';
import 'package:db_projeto/data/qr_scanner/datawedge_scanner_input.dart';
import 'package:db_projeto/data/qr_scanner/mobile_scanner_qr_repository.dart';
import 'package:db_projeto/domain/batch/usecases/save_batch.dart';
import 'package:db_projeto/domain/qr_scanner/usercases/scan_qr_and_create_batch_item.dart';

class BatchFactory {
  static BatchFormController create() {
    // 1. Infra
    final firestore = FirebaseFirestore.instance;
    final batchRepository = FirestoreBatchRepository(firestore);
    final saveBatch = SaveBatch(batchRepository);

    final qrRepository = MobileScannerQrRepository();
    final scanQr = ScanQrAndCreateBatchItem(qrRepository);

    // 2. Controller (PRIMEIRO)
    final controller = BatchFormController(
      saveBatch: saveBatch,
      scanQrAndCreateBatchItem: scanQr,
    );

    // 3. Scanner físico ZEBRA
    final scanner = DataWedgeScannerInput();
    scanner.start();

    // 4. Conectar scanner → controller
    scanner.onScan.listen((code) {
      controller.addItemFromCode(code);
    });

    // 5. Registrar dispose
    controller.registerDisposable(scanner);

    // 6. Retornar controller
    return controller;
  }
}
