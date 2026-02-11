// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:innamoratoapp/src/pages/payment/models/request_produto_quantidade.dart';

class RequestPix {
  num? valor;
  String? descricao;

  String? email;
  String? name;
  String? cnpj;
  List<RequestProdutoQuantidade> produtosQuantidade;
  RequestPix({
    this.valor,
    this.descricao,
    this.email,
    this.name,
    this.cnpj,
    required this.produtosQuantidade,
  });

  RequestPix copyWith({
    num? valor,
    String? descricao,
    String? email,
    String? name,
    String? cnpj,
    List<RequestProdutoQuantidade>? produtosQuantidade,
  }) {
    return RequestPix(
      valor: valor ?? this.valor,
      descricao: descricao ?? this.descricao,
      email: email ?? this.email,
      name: name ?? this.name,
      cnpj: cnpj ?? this.cnpj,
      produtosQuantidade: produtosQuantidade ?? this.produtosQuantidade,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'valor': valor,
      'descricao': descricao,
      'email': email,
      'name': name,
      'cnpj': cnpj,
      'produtosQuantidade': produtosQuantidade.map((x) => x.toMap()).toList(),
    };
  }

  factory RequestPix.fromMap(Map<String, dynamic> map) {
    return RequestPix(
      valor: map['valor'] != null ? map['valor'] as num : null,
      descricao: map['descricao'] != null ? map['descricao'] as String : null,
      email: map['email'] != null ? map['email'] as String : null,
      name: map['name'] != null ? map['name'] as String : null,
      cnpj: map['cnpj'] != null ? map['cnpj'] as String : null,
      produtosQuantidade: map['produtosQuantidade'] is List
          ? (map['produtosQuantidade'] as List)
                .map(
                  (e) => RequestProdutoQuantidade.fromMap(
                    Map<String, dynamic>.from(e),
                  ),
                )
                .toList()
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory RequestPix.fromJson(String source) =>
      RequestPix.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RequestPix(valor: $valor, descricao: $descricao, email: $email, name: $name, cnpj: $cnpj, produtosQuantidade: $produtosQuantidade)';
  }

  @override
  bool operator ==(covariant RequestPix other) {
    if (identical(this, other)) return true;

    return other.valor == valor &&
        other.descricao == descricao &&
        other.email == email &&
        other.name == name &&
        other.cnpj == cnpj &&
        listEquals(other.produtosQuantidade, produtosQuantidade);
  }

  @override
  int get hashCode {
    return valor.hashCode ^
        descricao.hashCode ^
        email.hashCode ^
        name.hashCode ^
        cnpj.hashCode ^
        produtosQuantidade.hashCode;
  }
}
