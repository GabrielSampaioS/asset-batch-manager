import 'package:db_projeto/data/qr_scanner/qr_scanner_repository.dart';
import 'package:db_projeto/domain/entities/batch_item.dart';

class ScanQrAndCreateBatchItems {
  final QrScannerRepository qrScannerRepository;

  ScanQrAndCreateBatchItems(this.qrScannerRepository);

  Future<BatchItem?> call() async {
    final String? qrData = await qrScannerRepository.scan();

    if (qrData == null || qrData.trim().isEmpty) {
      return null;
    }

    final item = BatchItem.fromQr(qrData);

    if (item.isEmpty) {
      return null;
    }

    return item;
  }
}
