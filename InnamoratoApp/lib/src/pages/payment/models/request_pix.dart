// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class RequestPix {
  num? valor;
  String? descricao;

  String? email;
  String? name;
  String? cnpj;
  RequestPix({this.valor, this.descricao, this.email, this.name, this.cnpj});

  RequestPix copyWith({
    num? valor,
    String? descricao,
    String? email,
    String? name,
    String? cnpj,
  }) {
    return RequestPix(
      valor: valor ?? this.valor,
      descricao: descricao ?? this.descricao,
      email: email ?? this.email,
      name: name ?? this.name,
      cnpj: cnpj ?? this.cnpj,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'valor': valor,
      'descricao': descricao,
      'email': email,
      'name': name,
      'cnpj': cnpj,
    };
  }

  factory RequestPix.fromMap(Map<String, dynamic> map) {
    return RequestPix(
      valor: map['valor'] ?? 0.0,
      descricao: map['descricao'] ?? "",
      email: map['email'] ?? "",
      name: map['name'] ?? "",
      cnpj: map['cnpj'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory RequestPix.fromJson(String source) =>
      RequestPix.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'RequestPix(valor: $valor, descricao: $descricao, email: $email, name: $name, cnpj: $cnpj)';
  }

  @override
  bool operator ==(covariant RequestPix other) {
    if (identical(this, other)) return true;

    return other.valor == valor &&
        other.descricao == descricao &&
        other.email == email &&
        other.name == name &&
        other.cnpj == cnpj;
  }

  @override
  int get hashCode {
    return valor.hashCode ^
        descricao.hashCode ^
        email.hashCode ^
        name.hashCode ^
        cnpj.hashCode;
  }
}
