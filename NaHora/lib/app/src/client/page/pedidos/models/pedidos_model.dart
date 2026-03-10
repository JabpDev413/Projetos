// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:nahora/app/src/client/page/pedidos/models/pedido_produto_response.dart';

class PedidosModel {
  int? pedidoId;
  int? pedidoNumero;
  String? pedidoStatus;
  String? tempoEstimado;
  DateTime? horaEntrega;
  String? nomeMotorista;
  bool? favorito;
  List<PedidoProdutoResponse>? produto;
  double? produtoPreco;
  PedidosModel({
    this.pedidoId,
    this.pedidoNumero,
    this.pedidoStatus,
    this.tempoEstimado,
    this.horaEntrega,
    this.nomeMotorista,
    this.favorito,
    this.produto,
    this.produtoPreco,
  });

  PedidosModel copyWith({
    int? pedidoId,
    int? pedidoNumero,
    String? pedidoStatus,
    String? tempoEstimado,
    DateTime? horaEntrega,
    String? nomeMotorista,
    bool? favorito,
    List<PedidoProdutoResponse>? produto,
    double? produtoPreco,
  }) {
    return PedidosModel(
      pedidoId: pedidoId ?? this.pedidoId,
      pedidoNumero: pedidoNumero ?? this.pedidoNumero,
      pedidoStatus: pedidoStatus ?? this.pedidoStatus,
      tempoEstimado: tempoEstimado ?? this.tempoEstimado,
      horaEntrega: horaEntrega ?? this.horaEntrega,
      nomeMotorista: nomeMotorista ?? this.nomeMotorista,
      favorito: favorito ?? this.favorito,
      produto: produto ?? this.produto,
      produtoPreco: produtoPreco ?? this.produtoPreco,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pedidoId': pedidoId,
      'pedidoNumero': pedidoNumero,
      'pedidoStatus': pedidoStatus,
      'tempoEstimado': tempoEstimado,
      'horaEntrega': horaEntrega != null
          ? "${horaEntrega!.year.toString().padLeft(4, '0')}-"
                "${horaEntrega?.month.toString().padLeft(2, '0')}-"
                "${horaEntrega?.day.toString().padLeft(2, '0')}"
          : null,
      'nomeMotorista': nomeMotorista,
      'favorito': favorito,
      'produto': produto?.map((x) => x.toMap()).toList(),
      'produtoPreco': produtoPreco,
    };
  }

  factory PedidosModel.fromMap(Map<String, dynamic> map) {
    return PedidosModel(
      pedidoId: map['pedidoId'] != null ? map['pedidoId'] as int : null,
      pedidoNumero: map['pedidoNumero'] != null
          ? map['pedidoNumero'] as int
          : null,
      pedidoStatus: map['pedidoStatus'] != null
          ? map['pedidoStatus'] as String
          : null,
      tempoEstimado: map['tempoEstimado'] != null
          ? map['tempoEstimado'] as String
          : null,
      horaEntrega: map['horaEntrega'] != null
          ? DateTime.parse(map['horaEntrega'])
          : null,
      nomeMotorista: map['nomeMotorista'] != null
          ? map['nomeMotorista'] as String
          : null,
      favorito: map['favorito'] != null ? map['favorito'] as bool : null,
      produto: map['produtos'] != null
          ? List<PedidoProdutoResponse>.from(
              map['produtos'].map((x) => PedidoProdutoResponse.fromMap(x)),
            )
          : [],
      produtoPreco: map['produtoPreco'] ?? 0.0,
    );
  }

  String toJson() => json.encode(toMap());

  factory PedidosModel.fromJson(String source) =>
      PedidosModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PedidosModel(pedidoId: $pedidoId, pedidoNumero: $pedidoNumero, pedidoStatus: $pedidoStatus, tempoEstimado: $tempoEstimado, horaEntrega: $horaEntrega, nomeMotorista: $nomeMotorista, favorito: $favorito, produto: $produto, produtoPreco: $produtoPreco)';
  }

  @override
  bool operator ==(covariant PedidosModel other) {
    if (identical(this, other)) return true;

    return other.pedidoId == pedidoId &&
        other.pedidoNumero == pedidoNumero &&
        other.pedidoStatus == pedidoStatus &&
        other.tempoEstimado == tempoEstimado &&
        other.horaEntrega == horaEntrega &&
        other.nomeMotorista == nomeMotorista &&
        other.favorito == favorito &&
        listEquals(other.produto, produto) &&
        other.produtoPreco == produtoPreco;
  }

  @override
  int get hashCode {
    return pedidoId.hashCode ^
        pedidoNumero.hashCode ^
        pedidoStatus.hashCode ^
        tempoEstimado.hashCode ^
        horaEntrega.hashCode ^
        nomeMotorista.hashCode ^
        favorito.hashCode ^
        produto.hashCode ^
        produtoPreco.hashCode;
  }
}
