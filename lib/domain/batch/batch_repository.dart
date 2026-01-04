import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';

abstract class BatchRepository {
  Future<void> saveBatch({
    required Batch batch,
    required List<BatchItems> items,
  });
}
