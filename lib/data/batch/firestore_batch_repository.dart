import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:db_projeto/domain/batch/batch_repository.dart';

class FirestoreBatchRepository implements BatchRepository {
  final FirebaseFirestore db;
  FirestoreBatchRepository(this.db);

  @override
  Future<void> saveBatch({
    required Batch batch,
    required List<BatchItems> items,
  }) async {
    final company = batch.companyId;
    final batchRef = db.collection(company).doc(batch.id);

    final writeBatch = db.batch();
    writeBatch.set(batchRef, batch.toMap());

    for (final item in items) {
      final itemRef = batchRef.collection("BatchItems").doc(item.id);
      writeBatch.set(itemRef, item.toMap());
    }

    await writeBatch.commit();
  }
}
