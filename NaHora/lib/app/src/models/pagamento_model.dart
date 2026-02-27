// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PagamentoModel {
  int? id;
  String? metodo;
  String? sigla;
  PagamentoModel({this.id, this.metodo, this.sigla});

  PagamentoModel copyWith({int? id, String? metodo, String? sigla}) {
    return PagamentoModel(
      id: id ?? this.id,
      metodo: metodo ?? this.metodo,
      sigla: sigla ?? this.sigla,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'metodo': metodo, 'sigla': sigla};
  }

  factory PagamentoModel.fromMap(Map<String, dynamic> map) {
    return PagamentoModel(
      id: map['id'] != null ? map['id'] as int : null,
      metodo: map['metodo'] != null ? map['metodo'] as String : null,
      sigla: map['sigla'] != null ? map['sigla'] as String : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory PagamentoModel.fromJson(String source) =>
      PagamentoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'PagamentoModel(id: $id, metodo: $metodo, sigla: $sigla)';

  @override
  bool operator ==(covariant PagamentoModel other) {
    if (identical(this, other)) return true;

    return other.id == id && other.metodo == metodo && other.sigla == sigla;
  }

  @override
  int get hashCode => id.hashCode ^ metodo.hashCode ^ sigla.hashCode;
}
