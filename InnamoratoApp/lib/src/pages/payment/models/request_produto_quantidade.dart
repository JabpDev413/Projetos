// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RequestProdutoQuantidade {
  int? produtoId;
  int? quantidade;
  RequestProdutoQuantidade({this.produtoId, this.quantidade});

  RequestProdutoQuantidade copyWith({int? produtoId, int? quantidade}) {
    return RequestProdutoQuantidade(
      produtoId: produtoId ?? this.produtoId,
      quantidade: quantidade ?? this.quantidade,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'produtoId': produtoId, 'quantidade': quantidade};
  }

  factory RequestProdutoQuantidade.fromMap(Map<String, dynamic> map) {
    return RequestProdutoQuantidade(
      produtoId: map['produtoId'] ?? 0,
      quantidade: map['quantidade'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory RequestProdutoQuantidade.fromJson(String source) =>
      RequestProdutoQuantidade.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'RequestProdutoQuantidade(produtoId: $produtoId, quantidade: $quantidade)';

  @override
  bool operator ==(covariant RequestProdutoQuantidade other) {
    if (identical(this, other)) return true;

    return other.produtoId == produtoId && other.quantidade == quantidade;
  }

  @override
  int get hashCode => produtoId.hashCode ^ quantidade.hashCode;
}
