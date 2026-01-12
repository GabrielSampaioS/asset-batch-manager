import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:db_projeto/domain/batch/batch_repository.dart';

class SaveBatch {
  final BatchRepository repository;

  SaveBatch(this.repository);

  Future<void> call({
    required Batch batch,
    required List<BatchItems> items,
  }) async {
    if (items.isEmpty) {
      throw StateError("EMPTY_ITEMS");
    }
    if (batch.status.isEmpty) {
      throw StateError("EMPTY_STATUS");
    }
    await repository.saveBatch(batch: batch, items: items);
  }
}
