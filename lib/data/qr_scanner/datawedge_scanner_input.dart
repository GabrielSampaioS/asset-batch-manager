import 'dart:async';
import 'package:db_projeto/domain/qr_scanner/scanner_input.dart';
import 'package:flutter_datawedge/flutter_datawedge.dart';

class DataWedgeScannerInput implements ScannerInput {
  final FlutterDataWedge _dw = FlutterDataWedge();
  final _controller = StreamController<String>();
  StreamSubscription<ScanResult>? _sub;

  @override
  Stream<String> get onScan => _controller.stream;

  @override
  Future<void> start() async {
    await _dw.initialize();
    await _dw.createDefaultProfile(profileName: 'DefaultScanner');

    _sub = _dw.onScanResult.listen((r) {
      _controller.add(r.data);
    });
  }

  @override
  Future<void> dispose() async {
    await _sub?.cancel();
    await _controller.close();
  }
}
