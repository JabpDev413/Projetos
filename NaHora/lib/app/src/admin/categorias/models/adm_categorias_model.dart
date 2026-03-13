// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmCategoriasModel {
  int? id;
  String? nome;
  AdmCategoriasModel({this.id, this.nome});

  AdmCategoriasModel copyWith({int? id, String? nome}) {
    return AdmCategoriasModel(id: id ?? this.id, nome: nome ?? this.nome);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'nome': nome};
  }

  factory AdmCategoriasModel.fromMap(Map<String, dynamic> map) {
    return AdmCategoriasModel(id: map['id'] ?? 0, nome: map['nome'] ?? "");
  }

  String toJson() => json.encode(toMap());

  factory AdmCategoriasModel.fromJson(String source) =>
      AdmCategoriasModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'AdmCategoriasModel(id: $id, nome: $nome)';

  @override
  bool operator ==(covariant AdmCategoriasModel other) {
    if (identical(this, other)) return true;

    return other.id == id && other.nome == nome;
  }

  @override
  int get hashCode => id.hashCode ^ nome.hashCode;
}
