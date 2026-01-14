import 'package:db_projeto/domain/qr_scanner/qr_scanner_repository.dart';
import 'package:db_projeto/domain/batch/entities/batch_item.dart';

class ScanQrAndCreateBatchItem{
  final QrScannerRepository qrScannerRepository;

  ScanQrAndCreateBatchItem(this.qrScannerRepository);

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
