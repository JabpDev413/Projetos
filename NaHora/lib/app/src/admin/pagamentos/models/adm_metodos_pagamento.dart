// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class AdmMetodosPagamento {
  int? id;
  String? metodo;
  bool? ativo;
  AdmMetodosPagamento({this.id, this.metodo, this.ativo});

  AdmMetodosPagamento copyWith({int? id, String? metodo, bool? ativo}) {
    return AdmMetodosPagamento(
      id: id ?? this.id,
      metodo: metodo ?? this.metodo,
      ativo: ativo ?? this.ativo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'id': id, 'metodo': metodo, 'ativo': ativo};
  }

  factory AdmMetodosPagamento.fromMap(Map<String, dynamic> map) {
    return AdmMetodosPagamento(
      id: map['id'] ?? 0,
      metodo: map['metodo'] ?? "",
      ativo: map['ativo'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmMetodosPagamento.fromJson(String source) =>
      AdmMetodosPagamento.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'AdmMetodosPagamento(id: $id, metodo: $metodo, ativo: $ativo)';

  @override
  bool operator ==(covariant AdmMetodosPagamento other) {
    if (identical(this, other)) return true;

    return other.id == id && other.metodo == metodo && other.ativo == ativo;
  }

  @override
  int get hashCode => id.hashCode ^ metodo.hashCode ^ ativo.hashCode;
}
