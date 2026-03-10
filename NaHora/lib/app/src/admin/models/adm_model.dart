// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmModel {
  int? id;
  String? nome;
  String? endereco;
  double? coordenadas;
  bool? adm;
  AdmModel({this.id, this.nome, this.endereco, this.coordenadas, this.adm});

  AdmModel copyWith({
    int? id,
    String? nome,
    String? endereco,
    double? coordenadas,
    bool? adm,
  }) {
    return AdmModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      endereco: endereco ?? this.endereco,
      coordenadas: coordenadas ?? this.coordenadas,
      adm: adm ?? this.adm,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'endereco': endereco,
      'coordenadas': coordenadas,
      'adm': adm,
    };
  }

  factory AdmModel.fromMap(Map<String, dynamic> map) {
    return AdmModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      endereco: map['endereco'] ?? "",
      coordenadas: map['coordenadas'] ?? 0.0,
      adm: map['adm'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmModel.fromJson(String source) =>
      AdmModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmModel(id: $id, nome: $nome, endereco: $endereco, coordenadas: $coordenadas, adm: $adm)';
  }

  @override
  bool operator ==(covariant AdmModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.endereco == endereco &&
        other.coordenadas == coordenadas &&
        other.adm == adm;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        nome.hashCode ^
        endereco.hashCode ^
        coordenadas.hashCode ^
        adm.hashCode;
  }
}
