import 'dart:convert';

class BatchItems {
  final String id;
  final String assetCode;
  final String errorReason;
  final String validationStatus;

  const BatchItems({
    required this.id,
    required this.assetCode,
    required this.errorReason,
    required this.validationStatus,
  });

  /// Converte JSON (API) → Model
  factory BatchItems.fromMap(Map<String, dynamic> map) {
    return BatchItems(
      id: map['id'] as String,
      assetCode: map['assetCode'] as String,
      errorReason: map['errorReason'] as String,
      validationStatus: map['validationStatus'] as String,
    );
  }

  /// Converte Model → Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'assetCode': assetCode,
      'errorReason': errorReason,
      'validationStatus': validationStatus,
    };
  }

  /// JSON string → Model
  factory BatchItems.fromJson(String source) =>
      BatchItems.fromMap(json.decode(source) as Map<String, dynamic>);

  /// Model → JSON string
  String toJson() => json.encode(toMap());
}
