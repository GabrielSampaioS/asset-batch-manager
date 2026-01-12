import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/controller/batch_form/batch_form_controller.dart';
import 'package:db_projeto/data/batch/firestore_batch_repository.dart';
import 'package:db_projeto/data/qr_scanner/mobile_scanner_qr_repository.dart';
import 'package:db_projeto/domain/batch/usecases/save_batch.dart';
import 'package:db_projeto/domain/qr_scanner/usercases/scan_qr_and_create_batch_item.dart';

class BatchFactory {
  static BatchFormController create() {
    final firestore = FirebaseFirestore.instance;

    final batchRepository = FirestoreBatchRepository(firestore);
    final saveBatch = SaveBatch(batchRepository);

    final qrRepository = MobileScannerQrRepository();
    final scanQr = ScanQrAndCreateBatchItem(qrRepository);

    return BatchFormController(
      saveBatch: saveBatch,
      scanQrAndCreateBatchItem: scanQr,
    );
  }
}
