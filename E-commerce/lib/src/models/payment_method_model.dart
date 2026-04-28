// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PaymentMethodModel {
  int id;
  String nome;
  String descricao;
  bool ative;
  PaymentMethodModel({
    required this.id,
    required this.nome,
    required this.descricao,
    required this.ative,
  });

  PaymentMethodModel copyWith({
    int? id,
    String? nome,
    String? descricao,
    bool? ative,
  }) {
    return PaymentMethodModel(
      id: id ?? this.id,
      nome: nome ?? this.nome,
      descricao: descricao ?? this.descricao,
      ative: ative ?? this.ative,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'nome': nome,
      'descricao': descricao,
      'ative': ative,
    };
  }

  factory PaymentMethodModel.fromMap(Map<String, dynamic> map) {
    return PaymentMethodModel(
      id: map['id'] ?? 0,
      nome: map['nome'] ?? "",
      descricao: map['descricao'] ?? "",
      ative: map['ative'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory PaymentMethodModel.fromJson(String source) =>
      PaymentMethodModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PaymentMethodModel(id: $id, nome: $nome, descricao: $descricao, ative: $ative)';
  }

  @override
  bool operator ==(covariant PaymentMethodModel other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.nome == nome &&
        other.descricao == descricao &&
        other.ative == ative;
  }

  @override
  int get hashCode {
    return id.hashCode ^ nome.hashCode ^ descricao.hashCode ^ ative.hashCode;
  }
}
