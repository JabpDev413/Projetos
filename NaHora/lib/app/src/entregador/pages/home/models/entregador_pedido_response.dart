// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class EntregadorPedidoResponse {
  int? id;
  int? codigo;
  double? valor;
  String? cliente;
  int? quantidadeItens;
  String? status;
  String? endereco;
  double? taxaEntrega;
  String? coordenadas;
  EntregadorPedidoResponse({
    this.id,
    this.codigo,
    this.valor,
    this.cliente,
    this.quantidadeItens,
    this.status,
    this.endereco,
    this.taxaEntrega,
    this.coordenadas,
  });

  EntregadorPedidoResponse copyWith({
    int? id,
    int? codigo,
    double? valor,
    String? cliente,
    int? quantidadeItens,
    String? status,
    String? endereco,
    double? taxaEntrega,
    String? coordenadas,
  }) {
    return EntregadorPedidoResponse(
      id: id ?? this.id,
      codigo: codigo ?? this.codigo,
      valor: valor ?? this.valor,
      cliente: cliente ?? this.cliente,
      quantidadeItens: quantidadeItens ?? this.quantidadeItens,
      status: status ?? this.status,
      endereco: endereco ?? this.endereco,
      taxaEntrega: taxaEntrega ?? this.taxaEntrega,
      coordenadas: coordenadas ?? this.coordenadas,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'codigo': codigo,
      'valor': valor,
      'cliente': cliente,
      'quantidadeItens': quantidadeItens,
      'status': status,
      'endereco': endereco,
      'taxaEntrega': taxaEntrega,
      'coordenadas': coordenadas,
    };
  }

  factory EntregadorPedidoResponse.fromMap(Map<String, dynamic> map) {
    return EntregadorPedidoResponse(
      id: map['id'] ?? 0,
      codigo: map['codigo'] ?? 0,
      valor: map['valor'] ?? 0.0,
      cliente: map['cliente'] ?? "",
      quantidadeItens: map['quantidadeItens'] ?? 0,
      status: map['status'] ?? "",
      endereco: map['endereco'] ?? "",
      taxaEntrega: map['taxaEntrega'] ?? 0.0,
      coordenadas: map['coordenadas'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory EntregadorPedidoResponse.fromJson(String source) =>
      EntregadorPedidoResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'EntregadorPedidoResponse(id: $id, codigo: $codigo, valor: $valor, cliente: $cliente, quantidadeItens: $quantidadeItens, status: $status, endereco: $endereco, taxaEntrega: $taxaEntrega, coordenadas: $coordenadas)';
  }

  @override
  bool operator ==(covariant EntregadorPedidoResponse other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.codigo == codigo &&
        other.valor == valor &&
        other.cliente == cliente &&
        other.quantidadeItens == quantidadeItens &&
        other.status == status &&
        other.endereco == endereco &&
        other.taxaEntrega == taxaEntrega &&
        other.coordenadas == coordenadas;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        codigo.hashCode ^
        valor.hashCode ^
        cliente.hashCode ^
        quantidadeItens.hashCode ^
        status.hashCode ^
        endereco.hashCode ^
        taxaEntrega.hashCode ^
        coordenadas.hashCode;
  }
}
