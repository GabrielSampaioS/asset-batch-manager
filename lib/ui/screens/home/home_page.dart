import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:db_projeto/domain/enums/asset_type.dart';
import 'package:db_projeto/domain/enums/status_type.dart';
import 'package:flutter/material.dart';
import 'package:db_projeto/app/models/batch.dart';
import 'package:db_projeto/app/models/batch_itens.dart';
import 'package:uuid/uuid.dart';

//formar hora no form
import 'package:intl/intl.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Batch> listBatch = [];
  final List<BatchItems> listBatchItens = [];
  FirebaseFirestore db = FirebaseFirestore.instance;

  @override
  void initState() {
    super.initState();
    refresh();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("V1 - FireBase BS One")),
      floatingActionButton: FloatingActionButton(
        onPressed: showFormModal,
        child: const Icon(Icons.add),
      ),
      body: listBatch.isEmpty
          ? const Center(
              child: Text(
                "Nenhum lançamento de movimentação",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: listBatch.length,
              itemBuilder: (context, index) {
                final model = listBatch[index];
                return ListTile(
                  leading: const Icon(Icons.abc_outlined),
                  title: Text(model.assetType),
                );
              },
            ),
    );
  }

  void showFormModal() {
    // Labels à serem mostradas no Modal
    String labelTitle = "Realizar nova movimentação";
    String labelConfirmationButton = "Salvar";
    String labelSkipButton = "Cancelar";
    AssetType? selectedAssetType;
    StatusType? selectedStatusType;

    //final Map<String, TextEditingController> controllers = {
    //'assetType': TextEditingController(),
    //'companyId': TextEditingController(),
    //"failedItems": TextEditingController(),
    //"processedItems": TextEditingController(),
    //"requestedBy": TextEditingController(),
    //"status": TextEditingController(),
    //};

    // Função do Flutter que mostra o modal na tela
    showModalBottomSheet(
      context: context,

      //css
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),

      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.all(23),

          //Form do Batch
          child: ListView(
            children: [
              Text(labelTitle, style: Theme.of(context).textTheme.bodyLarge),

              DropdownButtonFormField<AssetType>(
                initialValue: selectedAssetType,
                decoration: const InputDecoration(
                  labelText: "Tipo de lançamento",
                ),
                items: AssetType.values.map((type) {
                  return DropdownMenuItem<AssetType>(
                    value: type,
                    child: Text(/*type.label*/ "Linha comentada"),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedAssetType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Selecione um tipo';
                  }
                  return null;
                },
              ),

              TextFormField(
                enabled: false,
                initialValue: "ACHE",
                //controller: controllers["companyId"],
              ),
              TextFormField(
                enabled: false,
                initialValue: DateFormat(
                  'dd/MM/yyyy HH:mm',
                ).format(DateTime.now()),
                //controller: controllers["createdAt"],
              ),
              TextFormField(
                enabled: false,
                initialValue: "Gabriel",
                //controller: controllers["requestedBy"],
              ),

              DropdownButtonFormField<StatusType>(
                initialValue: selectedStatusType,
                decoration: const InputDecoration(
                  labelText: "Tipo de lançamento",
                ),
                items: StatusType.values.map((type) {
                  return DropdownMenuItem<StatusType>(
                    value: type,
                    child: Text(/*type.label*/ "Linha comentada"),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedStatusType = value;
                  });
                },
                validator: (value) {
                  if (value == null) {
                    return 'Selecione um tipo';
                  }
                  return null;
                },
              ),

              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    child: Text(labelSkipButton),
                  ),
                  const SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () async {
                      final batchId = const Uuid().v1();

                      // Criar um objeto batch com as infos
                      Batch batch = Batch(
                        id: batchId,
                        assetType: /*selectedAssetType?.label ??*/ "Erro",
                        companyId: "ACHE",
                        createdAt: Timestamp.now(),
                        failedItems: 0,
                        processedItems: 0,
                        requestedBy: "Gabriel",
                        status: /* selectedStatusType?.label ??*/ "Erro",
                        totalItems: listBatchItens.length,
                      );

                      // Salvar no Firestore mudar para WriteBatch no futuro
                      final batchRef = db.collection("Batch").doc(batchId);
                      await batchRef.set(batch.toMap());

                      //db.collection("Batch").doc(batch.id).set(batch.toMap());
                      //salvar subcollection
                      for (var item in listBatchItens) {
                        await batchRef
                            .collection("BatchItems")
                            .doc(item.id)
                            .set(item.toMap());
                      }
                      refresh();
                      clearForm();

                      // Fechar o Modal
                      Navigator.pop(context);
                    },
                    child: Text(labelConfirmationButton),
                  ),
                  const Spacer(),
                  FloatingActionButton(
                    onPressed: showFormModalItens,
                    child: const Icon(Icons.qr_code),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  void showFormModalItens() {
    String labelTitle = "Informações do lançamento";
    String labelConfirmationButton = "Add Item";
    //String labelSkipButton = "Cancelar";

    final Map<String, TextEditingController> controllers = {
      'assetCode': TextEditingController(),
    };

    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height,
          padding: const EdgeInsets.all(23),
          child: ListView(
            children: [
              Text(labelTitle, style: Theme.of(context).textTheme.bodyLarge),

              TextFormField(
                controller: controllers['assetCode'],
                decoration: InputDecoration(label: Text("Codigo")),
              ),

              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () {
                  BatchItems batchItems = BatchItems(
                    id: Uuid().v1(),
                    assetCode: controllers['assetCode']!.text,
                    errorReason: 'NoError',
                    validationStatus: 'NoValadationYet',
                  );

                  listBatchItens.add(batchItems);
                },
                child: Text(labelConfirmationButton),
              ),
            ],
          ),
        );
      },
    );
  }

  void refresh() async {
    List<Batch> tempBatch = [];
    QuerySnapshot<Map<String, dynamic>> snapshot = await db
        .collection("Batch")
        .get();

    for (var doc in snapshot.docs) {
      tempBatch.add(Batch.fromMap(doc.data()));
    }

    setState(() {
      listBatch = tempBatch;
    });
  }

  void clearForm() {
    // Limpa lista de itens
    listBatchItens.clear();

    setState(() {});
  }
}
