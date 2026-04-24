// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProdutoSellerRequest {
  final int id;
  final String image;
  final String nome;
  final String descricao;
  final double preco;
  final String tamanho;
  final String categoria;
  final bool promocao;
  final int estoque;
  final double precoPromocao;
  final bool status;
  ProdutoSellerRequest({
    required this.id,
    required this.image,
    required this.nome,
    required this.descricao,
    required this.preco,
    required this.tamanho,
    required this.categoria,
    required this.promocao,
    required this.estoque,
    required this.precoPromocao,
    required this.status,
  });

  ProdutoSellerRequest copyWith({
    int? id,
    String? image,
    String? nome,
    String? descricao,
    double? preco,
    String? tamanho,
    String? categoria,
    bool? promocao,
    int? estoque,
    double? precoPromocao,
    bool? status,
  }) {
    return ProdutoSellerRequest(
      id: id ?? this.id,
      image: image ?? this.image,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      preco: preco ?? this.preco,
      tamanho: tamanho ?? this.tamanho,
      categoria: categoria ?? this.categoria,
      promocao: promocao ?? this.promocao,
      estoque: estoque ?? this.estoque,
      precoPromocao: precoPromocao ?? this.precoPromocao,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'image': image,
      'nome': nome,
      'descricao': descricao,
      'preco': preco,
      'tamanho': tamanho,
      'categoria': categoria,
      'promocao': promocao,
      'estoque': estoque,
      'precoPromocao': precoPromocao,
      'status': status,
    };
  }

  factory ProdutoSellerRequest.fromMap(Map<String, dynamic> map) {
    return ProdutoSellerRequest(
      id: map['id'] ?? 0,
      image: map['image'] ?? "",
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
      preco: map['preco'] ?? 0.0,
      tamanho: map['tamanho'] ?? "",
      categoria: map['categoria'] ?? "",
      promocao: map['promocao'] ?? false,
      estoque: map['estoque'] ?? 0,
      precoPromocao: map['precoPromocao'] ?? 0.0,
      status: map['status'] ?? true,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProdutoSellerRequest.fromJson(String source) =>
      ProdutoSellerRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ProdutoSellerRequest(id: $id, image: $image, nome: $nome, descricao: $descricao, preco: $preco, tamanho: $tamanho, categoria: $categoria, promocao: $promocao, estoque: $estoque, precoPromocao: $precoPromocao, status: $status)';
  }

  @override
  bool operator ==(covariant ProdutoSellerRequest other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.image == image &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.preco == preco &&
        other.tamanho == tamanho &&
        other.categoria == categoria &&
        other.promocao == promocao &&
        other.estoque == estoque &&
        other.precoPromocao == precoPromocao &&
        other.status == status;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        image.hashCode ^
        nome.hashCode ^
        descricao.hashCode ^
        preco.hashCode ^
        tamanho.hashCode ^
        categoria.hashCode ^
        promocao.hashCode ^
        estoque.hashCode ^
        precoPromocao.hashCode ^
        status.hashCode;
  }
}
