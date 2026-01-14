class BatchItem {
  final String code;

  BatchItem({required this.code});

  factory BatchItem.fromQr(String qr) {
    return BatchItem(code: qr);
  }

  bool get isEmpty => code.trim().isEmpty;
}
