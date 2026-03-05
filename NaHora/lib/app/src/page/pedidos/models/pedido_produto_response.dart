// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PedidoProdutoResponse {
  int? produtoId;
  String? produtoNome;
  String? produtosDescricao;

  int? quantidade;
  PedidoProdutoResponse({
    this.produtoId,
    this.produtoNome,
    this.produtosDescricao,
    this.quantidade,
  });

  PedidoProdutoResponse copyWith({
    int? produtoId,
    String? produtoNome,
    String? produtosDescricao,
    int? quantidade,
  }) {
    return PedidoProdutoResponse(
      produtoId: produtoId ?? this.produtoId,
      produtoNome: produtoNome ?? this.produtoNome,
      produtosDescricao: produtosDescricao ?? this.produtosDescricao,
      quantidade: quantidade ?? this.quantidade,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'produtoId': produtoId,
      'produtoNome': produtoNome,
      'produtosDescricao': produtosDescricao,
      'quantidade': quantidade,
    };
  }

  factory PedidoProdutoResponse.fromMap(Map<String, dynamic> map) {
    return PedidoProdutoResponse(
      produtoId: map['produtoId'] != null ? map['produtoId'] as int : null,
      produtoNome: map['produtoNome'] != null
          ? map['produtoNome'] as String
          : null,
      produtosDescricao: map['produtosDescricao'] != null
          ? map['produtosDescricao'] as String
          : null,
      quantidade: map['quantidade'] != null ? map['quantidade'] as int : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PedidoProdutoResponse.fromJson(String source) =>
      PedidoProdutoResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'PedidoProdutoResponse(produtoId: $produtoId, produtoNome: $produtoNome, produtosDescricao: $produtosDescricao, quantidade: $quantidade)';
  }

  @override
  bool operator ==(covariant PedidoProdutoResponse other) {
    if (identical(this, other)) return true;

    return other.produtoId == produtoId &&
        other.produtoNome == produtoNome &&
        other.produtosDescricao == produtosDescricao &&
        other.quantidade == quantidade;
  }

  @override
  int get hashCode {
    return produtoId.hashCode ^
        produtoNome.hashCode ^
        produtosDescricao.hashCode ^
        quantidade.hashCode;
  }
}
