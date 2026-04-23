// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class ProdutoSellerResponde {
  final int id;
  final String name;
  final String description;
  final double price;
  final String tamanho;
  final int stock;
  final String imageName;
  final int category;
  final int store;
  final bool promocao;
  final double precoPromocional;
  final int avaliacao;
  final int vendas;
  final bool status;
  ProdutoSellerResponde({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.tamanho,
    required this.stock,
    required this.imageName,
    required this.category,
    required this.store,
    required this.promocao,
    required this.precoPromocional,
    required this.avaliacao,
    required this.vendas,
    required this.status,
  });

  ProdutoSellerResponde copyWith({
    int? id,
    String? name,
    String? description,
    double? price,
    String? tamanho,
    int? stock,
    String? imageName,
    int? category,
    int? store,
    bool? promocao,
    double? precoPromocional,
    int? avaliacao,
    int? vendas,
    bool? status,
  }) {
    return ProdutoSellerResponde(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      tamanho: tamanho ?? this.tamanho,
      stock: stock ?? this.stock,
      imageName: imageName ?? this.imageName,
      category: category ?? this.category,
      store: store ?? this.store,
      promocao: promocao ?? this.promocao,
      precoPromocional: precoPromocional ?? this.precoPromocional,
      avaliacao: avaliacao ?? this.avaliacao,
      vendas: vendas ?? this.vendas,
      status: status ?? this.status,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'tamanho': tamanho,
      'stock': stock,
      'imageName': imageName,
      'category': category,
      'store': store,
      'promocao': promocao,
      'precoPromocional': precoPromocional,
      'avaliacao': avaliacao,
      'vendas': vendas,
      'status': status,
    };
  }

  factory ProdutoSellerResponde.fromMap(Map<String, dynamic> map) {
    return ProdutoSellerResponde(
      id: map['id'] ?? 0,
      name: map['name'] ?? "",
      description: map['description'] ?? "",
      price: map['price'] ?? 0.0,
      tamanho: map['tamanho'] ?? "",
      stock: map['stock'] ?? 0,
      imageName: map['imageName'] ?? "",
      category: map['category'] ?? 0,
      store: map['store'] ?? 0,
      promocao: map['promocao'] ?? false,
      precoPromocional: map['precoPromocional'] ?? 0.0,
      avaliacao: map['avaliacao'] ?? 0,
      vendas: map['vendas'] ?? 0,
      status: map['status'] ?? true,
    );
  }

  String toJson() => json.encode(toMap());

  factory ProdutoSellerResponde.fromJson(String source) =>
      ProdutoSellerResponde.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'ProdutoSellerResponde(id: $id, name: $name, description: $description, price: $price, tamanho: $tamanho, stock: $stock, imageName: $imageName, category: $category, store: $store, promocao: $promocao, precoPromocional: $precoPromocional, avaliacao: $avaliacao, vendas: $vendas, status: $status)';
  }

  @override
  bool operator ==(covariant ProdutoSellerResponde other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.description == description &&
        other.price == price &&
        other.tamanho == tamanho &&
        other.stock == stock &&
        other.imageName == imageName &&
        other.category == category &&
        other.store == store &&
        other.promocao == promocao &&
        other.precoPromocional == precoPromocional &&
        other.avaliacao == avaliacao &&
        other.vendas == vendas &&
        other.status == status;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        description.hashCode ^
        price.hashCode ^
        tamanho.hashCode ^
        stock.hashCode ^
        imageName.hashCode ^
        category.hashCode ^
        store.hashCode ^
        promocao.hashCode ^
        precoPromocional.hashCode ^
        avaliacao.hashCode ^
        vendas.hashCode ^
        status.hashCode;
  }
}
