// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CategoriasModel {
  final String nome;
  final String descricao;
  CategoriasModel({required this.nome, required this.descricao});

  CategoriasModel copyWith({String? nome, String? descricao}) {
    return CategoriasModel(
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'nome': nome, 'descricao': descricao};
  }

  factory CategoriasModel.fromMap(Map<String, dynamic> map) {
    return CategoriasModel(
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory CategoriasModel.fromJson(String source) =>
      CategoriasModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'CategoriasModel(nome: $nome, descricao: $descricao)';

  @override
  bool operator ==(covariant CategoriasModel other) {
    if (identical(this, other)) return true;

    return other.nome == nome && other.descricao == descricao;
  }

  @override
  int get hashCode => nome.hashCode ^ descricao.hashCode;
}
