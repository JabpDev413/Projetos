// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CustomerDashboardResponse {
  final int id;
  final String name;
  final int avaliacao;
  final int totalAvaliacoes;
  final String tamanhos;
  final String cor;
  final String description;
  final String image;
  final int category;
  final int store;
  CustomerDashboardResponse({
    required this.id,
    required this.name,
    required this.avaliacao,
    required this.totalAvaliacoes,
    required this.tamanhos,
    required this.cor,
    required this.description,
    required this.image,
    required this.category,
    required this.store,
  });

  CustomerDashboardResponse copyWith({
    int? id,
    String? name,
    int? avaliacao,
    int? totalAvaliacoes,
    String? tamanhos,
    String? cor,
    String? description,
    String? image,
    int? category,
    int? store,
  }) {
    return CustomerDashboardResponse(
      id: id ?? this.id,
      name: name ?? this.name,
      avaliacao: avaliacao ?? this.avaliacao,
      totalAvaliacoes: totalAvaliacoes ?? this.totalAvaliacoes,
      tamanhos: tamanhos ?? this.tamanhos,
      cor: cor ?? this.cor,
      description: description ?? this.description,
      image: image ?? this.image,
      category: category ?? this.category,
      store: store ?? this.store,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'name': name,
      'avaliacao': avaliacao,
      'totalAvaliacoes': totalAvaliacoes,
      'tamanhos': tamanhos,
      'cor': cor,
      'description': description,
      'image': image,
      'category': category,
      'store': store,
    };
  }

  factory CustomerDashboardResponse.fromMap(Map<String, dynamic> map) {
    return CustomerDashboardResponse(
      id: map['id'] ?? 0,
      name: map['name'] ?? "",
      avaliacao: map['avaliacao'] ?? 0,
      totalAvaliacoes: map['totalAvaliacoes'] ?? 0.0,
      tamanhos: map['tamanhos'] ?? "",
      cor: map['cor'] ?? "",
      description: map['description'] ?? "",
      image: map['image'] ?? "",
      category: map['category'] ?? 0,
      store: map['store'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory CustomerDashboardResponse.fromJson(String source) =>
      CustomerDashboardResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'CustomerDashboardResponse(id: $id, name: $name, avaliacao: $avaliacao, totalAvaliacoes: $totalAvaliacoes, tamanhos: $tamanhos, cor: $cor, description: $description, image: $image, category: $category, store: $store)';
  }

  @override
  bool operator ==(covariant CustomerDashboardResponse other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.name == name &&
        other.avaliacao == avaliacao &&
        other.totalAvaliacoes == totalAvaliacoes &&
        other.tamanhos == tamanhos &&
        other.cor == cor &&
        other.description == description &&
        other.image == image &&
        other.category == category &&
        other.store == store;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        name.hashCode ^
        avaliacao.hashCode ^
        totalAvaliacoes.hashCode ^
        tamanhos.hashCode ^
        cor.hashCode ^
        description.hashCode ^
        image.hashCode ^
        category.hashCode ^
        store.hashCode;
  }
}
