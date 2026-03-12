// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class AdmPedidosModel {
  String? status;
  List<AdmPedidos>? pedidos;
  AdmPedidosModel({this.status, this.pedidos});

  AdmPedidosModel copyWith({String? status, List<AdmPedidos>? pedidos}) {
    return AdmPedidosModel(
      status: status ?? this.status,
      pedidos: pedidos ?? this.pedidos,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'status': status,
      'pedidos': pedidos?.map((x) => x.toMap()).toList(),
    };
  }

  factory AdmPedidosModel.fromMap(Map<String, dynamic> map) {
    return AdmPedidosModel(
      status: map['status'] != null ? map['status'] as String : null,
      pedidos: map['pedidos'] != null
          ? List<AdmPedidos>.from(
              map['pedidos'].map((x) => AdmPedidos.fromMap(x)),
            )
          : [],
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmPedidosModel.fromJson(String source) =>
      AdmPedidosModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'AdmPedidosModel(status: $status, pedidos: $pedidos)';

  @override
  bool operator ==(covariant AdmPedidosModel other) {
    if (identical(this, other)) return true;

    return other.status == status && listEquals(other.pedidos, pedidos);
  }

  @override
  int get hashCode => status.hashCode ^ pedidos.hashCode;
}

class AdmPedidos {
  int? pedidoId;
  int? pedidoNumero;
  DateTime? dataCriacao;
  DateTime? dataCofirmacao;
  DateTime? dataSaida;
  String? endereco;
  String? nomeMotorista;
  String? nomeCliente;
  double? total;
  double? textEntrega;
  List<AdmProdutos>? produtos;
  AdmPedidos({
    this.pedidoId,
    this.pedidoNumero,
    this.dataCriacao,
    this.dataCofirmacao,
    this.dataSaida,
    this.endereco,
    this.nomeMotorista,
    this.nomeCliente,
    this.total,
    this.produtos,
    this.textEntrega,
  });

  AdmPedidos copyWith({
    int? pedidoId,
    int? pedidoNumero,
    DateTime? dataCriacao,
    DateTime? dataCofirmacao,
    DateTime? dataSaida,
    String? endereco,
    String? nomeMotorista,
    String? nomeCliente,
    double? total,
    List<AdmProdutos>? produtos,
    double? textEntrega,
  }) {
    return AdmPedidos(
      pedidoId: pedidoId ?? this.pedidoId,
      pedidoNumero: pedidoNumero ?? this.pedidoNumero,
      dataCriacao: dataCriacao ?? this.dataCriacao,
      dataCofirmacao: dataCofirmacao ?? this.dataCofirmacao,
      dataSaida: dataSaida ?? this.dataSaida,
      endereco: endereco ?? this.endereco,
      nomeMotorista: nomeMotorista ?? this.nomeMotorista,
      nomeCliente: nomeCliente ?? this.nomeCliente,
      total: total ?? this.total,
      produtos: produtos ?? this.produtos,
      textEntrega: textEntrega ?? this.textEntrega,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pedidoId': pedidoId,
      'pedidoNumero': pedidoNumero,
      'dataCriacao': dataCriacao?.millisecondsSinceEpoch,
      'dataCofirmacao': dataCofirmacao?.millisecondsSinceEpoch,
      'dataSaida': dataSaida?.millisecondsSinceEpoch,
      'endereco': endereco,
      'nomeMotorista': nomeMotorista,
      'nomeCliente': nomeCliente,
      'total': total,
      'produtos': produtos?.map((x) => x.toMap()).toList(),
      'textEntrega': textEntrega,
    };
  }

  factory AdmPedidos.fromMap(Map<String, dynamic> map) {
    return AdmPedidos(
      pedidoId: map['pedidoId'] != null ? map['pedidoId'] as int : null,
      pedidoNumero: map['pedidoNumero'] != null
          ? map['pedidoNumero'] as int
          : null,
      dataCriacao: map['dataCriacao'] != null
          ? (map['dataCriacao'] is int
                ? DateTime.fromMillisecondsSinceEpoch(map['dataCriacao'])
                : DateTime.parse(map['dataCriacao'].toString()))
          : null,

      dataCofirmacao: map['dataCofirmacao'] != null
          ? (map['dataCofirmacao'] is int
                ? DateTime.fromMillisecondsSinceEpoch(map['dataCofirmacao'])
                : DateTime.parse(map['dataCofirmacao'].toString()))
          : null,

      dataSaida: map['dataSaida'] != null
          ? (map['dataSaida'] is int
                ? DateTime.fromMillisecondsSinceEpoch(map['dataSaida'])
                : DateTime.parse(map['dataSaida'].toString()))
          : null,
      endereco: map['endereco'] != null ? map['endereco'] as String : null,
      nomeMotorista: map['nomeMotorista'] != null
          ? map['nomeMotorista'] as String
          : null,
      nomeCliente: map['nomeCliente'] != null
          ? map['nomeCliente'] as String
          : null,
      total: map['total'] != null ? map['total'] as double : null,
      produtos: map['produtos'] != null
          ? List<AdmProdutos>.from(
              map['produtos'].map((x) => AdmProdutos.fromMap(x)),
            )
          : [],
      textEntrega: map['textEntrega'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmPedidos.fromJson(String source) =>
      AdmPedidos.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmPedidos(pedidoId: $pedidoId, pedidoNumero: $pedidoNumero, dataCriacao: $dataCriacao, dataCofirmacao: $dataCofirmacao, dataSaida: $dataSaida, endereco: $endereco, nomeMotorista: $nomeMotorista, nomeCliente: $nomeCliente, total: $total, produtos: $produtos, textEntrega: $textEntrega)';
  }

  @override
  bool operator ==(covariant AdmPedidos other) {
    if (identical(this, other)) return true;

    return other.pedidoId == pedidoId &&
        other.pedidoNumero == pedidoNumero &&
        other.dataCriacao == dataCriacao &&
        other.dataCofirmacao == dataCofirmacao &&
        other.dataSaida == dataSaida &&
        other.endereco == endereco &&
        other.nomeMotorista == nomeMotorista &&
        other.nomeCliente == nomeCliente &&
        other.total == total &&
        listEquals(other.produtos, produtos) &&
        other.textEntrega == textEntrega;
  }

  @override
  int get hashCode {
    return pedidoId.hashCode ^
        pedidoNumero.hashCode ^
        dataCriacao.hashCode ^
        dataCofirmacao.hashCode ^
        dataSaida.hashCode ^
        endereco.hashCode ^
        nomeMotorista.hashCode ^
        nomeCliente.hashCode ^
        total.hashCode ^
        produtos.hashCode ^
        textEntrega.hashCode;
  }
}

class AdmProdutos {
  int? produtoId;
  String? produtoNome;
  int? quantidade;
  double? preco;
  AdmProdutos({this.produtoId, this.produtoNome, this.quantidade, this.preco});

  AdmProdutos copyWith({
    int? produtoId,
    String? produtoNome,
    int? quantidade,
    double? preco,
  }) {
    return AdmProdutos(
      produtoId: produtoId ?? this.produtoId,
      produtoNome: produtoNome ?? this.produtoNome,
      quantidade: quantidade ?? this.quantidade,
      preco: preco ?? this.preco,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'produtoId': produtoId,
      'produtoNome': produtoNome,
      'quantidade': quantidade,
      'preco': preco,
    };
  }

  factory AdmProdutos.fromMap(Map<String, dynamic> map) {
    return AdmProdutos(
      produtoId: map['produtoId'] != null ? map['produtoId'] as int : null,
      produtoNome: map['produtoNome'] != null
          ? map['produtoNome'] as String
          : null,
      quantidade: map['quantidade'] != null ? map['quantidade'] as int : null,
      preco: map['preco'] != null ? map['preco'] as double : null,
    );
  }

  String toJson() => json.encode(toMap());

  factory AdmProdutos.fromJson(String source) =>
      AdmProdutos.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'AdmProdutos(produtoId: $produtoId, produtoNome: $produtoNome, quantidade: $quantidade, preco: $preco)';
  }

  @override
  bool operator ==(covariant AdmProdutos other) {
    if (identical(this, other)) return true;

    return other.produtoId == produtoId &&
        other.produtoNome == produtoNome &&
        other.quantidade == quantidade &&
        other.preco == preco;
  }

  @override
  int get hashCode {
    return produtoId.hashCode ^
        produtoNome.hashCode ^
        quantidade.hashCode ^
        preco.hashCode;
  }
}
