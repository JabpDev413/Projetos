// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategoriasModel {
  final int id;
  final String nome;
  final String descricao;
  CategoriasModel({
    required this.id,
    required this.nome,
    required this.descricao,
  });

  CategoriasModel copyWith({int? id, String? nome, String? descricao}) {
    return CategoriasModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'nome': nome, 'descricao': descricao};
  }

  factory CategoriasModel.fromMap(Map<String, dynamic> map) {
    return CategoriasModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriasModel.fromJson(String source) =>
      CategoriasModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'CategoriasModel(id: $id, nome: $nome, descricao: $descricao)';

  @override
  bool operator ==(covariant CategoriasModel other) {
    if (identical(this, other)) return true;

    return other.id == id && other.nome == nome && other.descricao == descricao;
  }

  @override
  int get hashCode => id.hashCode ^ nome.hashCode ^ descricao.hashCode;
}
