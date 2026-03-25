// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class EntregadorPedidoFinalizar {
  int? idPedido;
  int? codigo;
  EntregadorPedidoFinalizar({this.idPedido, this.codigo});

  EntregadorPedidoFinalizar copyWith({int? idPedido, int? codigo}) {
    return EntregadorPedidoFinalizar(
      idPedido: idPedido ?? this.idPedido,
      codigo: codigo ?? this.codigo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'idPedido': idPedido, 'codigo': codigo};
  }

  factory EntregadorPedidoFinalizar.fromMap(Map<String, dynamic> map) {
    return EntregadorPedidoFinalizar(
      idPedido: map['idPedido'] ?? 0,
      codigo: map['codigo'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory EntregadorPedidoFinalizar.fromJson(String source) =>
      EntregadorPedidoFinalizar.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() =>
      'EntregadorPedidoFinalizar(idPedido: $idPedido, codigo: $codigo)';

  @override
  bool operator ==(covariant EntregadorPedidoFinalizar other) {
    if (identical(this, other)) return true;

    return other.idPedido == idPedido && other.codigo == codigo;
  }

  @override
  int get hashCode => idPedido.hashCode ^ codigo.hashCode;
}
