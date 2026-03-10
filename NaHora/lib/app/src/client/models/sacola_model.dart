import 'dart:convert';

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

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'produtoId': produtoId,
      'quantidade': quantidade,
      'preco': preco,
    };
  }

  factory SacolaModel.fromMap(Map<String, dynamic> map) {
    return SacolaModel(
      produtoId: map['produtoId'] as int,
      quantidade: map['quantidade'] as int,
      preco: map['preco'] as double,
    );
  }

  String toJson() => json.encode(toMap());

  factory SacolaModel.fromJson(String source) =>
      SacolaModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'SacolaModel(produtoId: $produtoId, quantidade: $quantidade, preco: $preco)';

  @override
  bool operator ==(covariant SacolaModel other) {
    if (identical(this, other)) return true;

    return other.produtoId == produtoId &&
        other.quantidade == quantidade &&
        other.preco == preco;
  }

  @override
  int get hashCode => produtoId.hashCode ^ quantidade.hashCode ^ preco.hashCode;
}
