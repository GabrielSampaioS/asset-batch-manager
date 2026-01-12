abstract class ScannerInput {
  Stream<String> get onScan;
  Future<void> start();
  Future<void> dispose();
}
