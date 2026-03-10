// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class GerarPixRequest {
  String? descricao;
  num? valor;
  GerarPixRequest({this.descricao, this.valor});

  GerarPixRequest copyWith({String? descricao, num? valor}) {
    return GerarPixRequest(
      descricao: descricao ?? this.descricao,
      valor: valor ?? this.valor,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'descricao': descricao, 'valor': valor};
  }

  factory GerarPixRequest.fromMap(Map<String, dynamic> map) {
    return GerarPixRequest(
      descricao: map['descricao'] ?? "",
      valor: map['valor'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory GerarPixRequest.fromJson(String source) =>
      GerarPixRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'GerarPixRequest(descricao: $descricao, valor: $valor)';

  @override
  bool operator ==(covariant GerarPixRequest other) {
    if (identical(this, other)) return true;

    return other.descricao == descricao && other.valor == valor;
  }

  @override
  int get hashCode => descricao.hashCode ^ valor.hashCode;
}
