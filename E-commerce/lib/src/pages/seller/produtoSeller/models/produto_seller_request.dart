// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProdutoSellerRequest {
  final String image;
  final String nome;
  final String descricao;
  final double preco;
  final String tamanho;
  final String categoria;
  final bool promocao;
  final int estoque;
  final double precoPromoca;
  ProdutoSellerRequest({
    required this.image,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.tamanho,
    required this.categoria,
    required this.promocao,
    required this.estoque,
    required this.precoPromoca,
  });

  ProdutoSellerRequest copyWith({
    String? image,
    String? nome,
    String? descricao,
    double? preco,
    String? tamanho,
    String? categoria,
    bool? promocao,
    int? estoque,
    double? precoPromoca,
  }) {
    return ProdutoSellerRequest(
      image: image ?? this.image,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      preco: preco ?? this.preco,
      tamanho: tamanho ?? this.tamanho,
      categoria: categoria ?? this.categoria,
      promocao: promocao ?? this.promocao,
      estoque: estoque ?? this.estoque,
      precoPromoca: precoPromoca ?? this.precoPromoca,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'image': image,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'tamanho': tamanho,
      'categoria': categoria,
      'promocao': promocao,
      'estoque': estoque,
      'precoPromoca': precoPromoca,
    };
  }

  factory ProdutoSellerRequest.fromMap(Map<String, dynamic> map) {
    return ProdutoSellerRequest(
      image: map['image'] ?? "",
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
      preco: map['preco'] ?? 0.0,
      tamanho: map['tamanho'] ?? "",
      categoria: map['categoria'] ?? "",
      promocao: map['promocao'] ?? false,
      estoque: map['estoque'] ?? 0,
      precoPromoca: map['precoPromoca'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProdutoSellerRequest.fromJson(String source) =>
      ProdutoSellerRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProdutoSellerRequest(image: $image, nome: $nome, descricao: $descricao, preco: $preco, tamanho: $tamanho, categoria: $categoria, promocao: $promocao, estoque: $estoque, precoPromoca: $precoPromoca)';
  }

  @override
  bool operator ==(covariant ProdutoSellerRequest other) {
    if (identical(this, other)) return true;

    return other.image == image &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.preco == preco &&
        other.tamanho == tamanho &&
        other.categoria == categoria &&
        other.promocao == promocao &&
        other.estoque == estoque &&
        other.precoPromoca == precoPromoca;
  }

  @override
  int get hashCode {
    return image.hashCode ^
        nome.hashCode ^
        descricao.hashCode ^
        preco.hashCode ^
        tamanho.hashCode ^
        categoria.hashCode ^
        promocao.hashCode ^
        estoque.hashCode ^
        precoPromoca.hashCode;
  }
}
