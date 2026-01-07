import 'dart:convert';


// TODO: Problema de De Inversão de Dependência
import 'package:cloud_firestore/cloud_firestore.dart';

class Batch {
  final String id;
  final String assetType;
  final String companyId;
  final Timestamp createdAt;
  final int failedItems; //firebase
  final int processedItems; //firebase
  final String requestedBy;
  final String status; //firebase
  final int totalItems;

  const Batch({
    required this.id,
    required this.assetType,
    required this.companyId,
    required this.createdAt,
    required this.failedItems,
    required this.processedItems,
    required this.requestedBy,
    required this.status,
    required this.totalItems,
  });

  /// Converte JSON (API) → Model
  factory Batch.fromMap(Map<String, dynamic> map) {
    return Batch(
      id: map['id'] as String? ?? '',
      assetType: map['assetType'] as String,
      companyId: map['companyId'] as String,
      createdAt: map['createdAt'] as Timestamp,
      failedItems: map['failedItems'] as int,
      processedItems: map['processedItems'] as int,
      requestedBy: map['requestedBy'] as String,
      status: map['status'] as String,
      totalItems: map['totalItems'] as int,
    );
  }

  /// Converte Model → Map
  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'assetType': assetType,
      'companyId': companyId,
      'createdAt': createdAt,
      'failedItems': failedItems,
      'processedItems': processedItems,
      'requestedBy': requestedBy,
      'status': status,
      'totalItems': totalItems,
    };
  }

  /// Converte Model → Map
  Map<String, dynamic> toMapWithOutId() {
    return {
      'assetType': assetType,
      'companyId': companyId,
      'createdAt': createdAt,
      'failedItems': failedItems,
      'processedItems': processedItems,
      'requestedBy': requestedBy,
      'status': status,
      'totalItems': totalItems,
    };
  }

  /// JSON string → Model
  factory Batch.fromJson(String source) =>
      Batch.fromMap(json.decode(source) as Map<String, dynamic>);

  /// Model → JSON string
  String toJson() => json.encode(toMap());
}
