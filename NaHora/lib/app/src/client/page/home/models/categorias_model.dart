import 'package:nahora/app/src/client/models/produto_model.dart';

class CategoriasModel {
  final String categoria;
  final List<ProdutoModel> produtos;

  CategoriasModel({required this.categoria, required this.produtos});

  factory CategoriasModel.fromMap(Map<String, dynamic> map) {
    return CategoriasModel(
      categoria: map['categoria'],
      produtos: (map['produtos'] as List)
          .map((e) => ProdutoModel.fromMap(e))
          .toList(),
    );
  }
}
