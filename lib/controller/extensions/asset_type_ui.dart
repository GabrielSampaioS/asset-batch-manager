import '../../domain/enums/asset_type.dart';

extension AssetTypeUI on AssetType {
  String get title {
    switch (this) {
      case AssetType.sample:
        return "Amostras";
      case AssetType.equipment:
        return "Equipamentos";
      case AssetType.column:
        return "Colunas";
      case AssetType.document:
        return "Documentos";
      case AssetType.glassware:
        return "Vidrarias";
      case AssetType.material:
        return "Materiais";
    }
  }

  String get iconPath {
    switch (this) {
      case AssetType.sample:
        return "assets/icons/amostra.svg";
      case AssetType.equipment:
        return "assets/icons/equipamentos.svg";
      case AssetType.column:
        return "assets/icons/colunas.svg";
      case AssetType.document:
        return "assets/icons/documentos.svg";
      case AssetType.glassware:
        return "assets/icons/vidrarias.svg";
      case AssetType.material:
        return "assets/icons/padroes.svg";
    }
  }
}
