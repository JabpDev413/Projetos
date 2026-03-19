import 'package:nahora/app/src/client/models/produto_model.dart';

class CategoriasModel {
  final String categoria;
  final String icone;
  final List<ProdutoModel> produtos;

  CategoriasModel({
    required this.categoria,
    required this.produtos,
    required this.icone,
  });

  factory CategoriasModel.fromMap(Map<String, dynamic> map) {
    return CategoriasModel(
      categoria: map['categoria'] ?? "",
      icone: map['icone'] ?? "",
      produtos: (map['produtos'] as List)
          .map((e) => ProdutoModel.fromMap(e))
          .toList(),
    );
  }
}
