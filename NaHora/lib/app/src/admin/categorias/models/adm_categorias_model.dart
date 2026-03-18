// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmCategoriasModel {
  int? id;
  String? nome;
  String? icone;
  String? cor;
  AdmCategoriasModel({this.id, this.nome, this.icone, this.cor});

  AdmCategoriasModel copyWith({
    int? id,
    String? nome,
    String? icone,
    String? cor,
  }) {
    return AdmCategoriasModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      icone: icone ?? this.icone,
      cor: cor ?? this.cor,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'icone': icone,
      'cor': cor,
    };
  }

  factory AdmCategoriasModel.fromMap(Map<String, dynamic> map) {
    return AdmCategoriasModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      icone: map['icone'] ?? "",
      cor: map['cor'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmCategoriasModel.fromJson(String source) =>
      AdmCategoriasModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmCategoriasModel(id: $id, nome: $nome, icone: $icone, cor: $cor)';
  }

  @override
  bool operator ==(covariant AdmCategoriasModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.icone == icone &&
        other.cor == cor;
  }

  @override
  int get hashCode {
    return id.hashCode ^ nome.hashCode ^ icone.hashCode ^ cor.hashCode;
  }
}
