// ignore_for_file: public_member_api_docs, sort_constructors_first
class SacolaModel {
  final int produtoId;
  int quantidade;
  final double preco;

  SacolaModel({
    required this.produtoId,
    required this.quantidade,
    required this.preco,
  });

  SacolaModel copyWith({int? produtoId, int? quantidade, double? preco}) {
    return SacolaModel(
      produtoId: produtoId ?? this.produtoId,
      quantidade: quantidade ?? this.quantidade,
      preco: preco ?? this.preco,
    );
  }
}
