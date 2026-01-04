import 'package:db_projeto/domain/qr_scanner/qr_scanner_repository.dart';
import 'package:flutter_barcode_scanner_plus/flutter_barcode_scanner_plus.dart';

class MobileScannerQrRepository implements QrScannerRepository {
  @override
  Future<String?> scan() async {
    String result = await FlutterBarcodeScanner.scanBarcode(
      '#FFFFFF',
      "Cancelar",
      false,
      ScanMode.QR,
    );

    if (result == '-1') {
      return null;
    } else {
      return result;
    }
  }
}
