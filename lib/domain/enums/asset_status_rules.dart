import 'asset_type.dart';
import 'status_type.dart';

extension AssetTypeStatusRules on AssetType {
  List<StatusType> get allowedStatus {
    switch (this) {
      // EQUIPAMENTOS
      case AssetType.equipment:
        return [
          StatusType.Em_Uso,
          StatusType.Em_Manutencao,
          StatusType.Em_Calibracao,
          StatusType.Fora_De_Uso,
          StatusType.Emprestado,
          StatusType.Cancelado,
        ];

      // COLUNA CROMATOGRÁFICA
      case AssetType.column:
        return [
          StatusType.Em_Utilizacao,
          StatusType.Em_Estoque,
          StatusType.Emprestada,
          StatusType.Transferida,
          StatusType.Devolvida_Cliente,
          StatusType.Fora_De_Uso,
          StatusType.Cancelado,
        ];

      // MOSTRA
      case AssetType.sample:
        return [
          StatusType.Recebida,
          StatusType.Em_Analise,
          StatusType.Analisada,
          StatusType.Em_Utilizacao,
          StatusType.Devolvida_Cliente,
          StatusType.Descartada,
          StatusType.Cancelada,
        ];

      // VIDRARIAS
      case AssetType.glassware:
        return [
          StatusType.Em_Utilizacao,
          StatusType.Em_Calibracao,
          StatusType.Aprovado,
          StatusType.Reprovado,
          StatusType.Fora_De_Uso,
          StatusType.Descartado,
          StatusType.Cancelado,
        ];

      // MATERIAL
      case AssetType.material:
        return [StatusType.Em_Utilizacao, StatusType.Cancelado];

      // DOCUMENTO / LMCDI
      case AssetType.document:
        return [
          StatusType.Ativo,
          StatusType.Em_Revisao,
          StatusType.Inativo,
          StatusType.Cancelado,
        ];
    }
  }
}
