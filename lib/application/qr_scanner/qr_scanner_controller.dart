import 'package:db_projeto/domain/qr_scanner/qr_scanner_repository.dart';
import 'package:db_projeto/domain/batch/entities/batch_item.dart';

class ScanQrAndCreateBatchItems {
  final QrScannerRepository qrScannerRepository;

  ScanQrAndCreateBatchItems(this.qrScannerRepository);

  Future<BatchItem?> call() async {
    final String? qrData = await qrScannerRepository.scan();

    if (qrData == null || qrData.isEmpty) {
      return null;
    }

    return BatchItem(code: qrData);
  }
}
