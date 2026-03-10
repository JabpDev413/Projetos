// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import 'package:nahora/app/src/client/models/sacola_model.dart';

class ClientePedidoRequest {
  num? subtotal;
  num? taxaEntrega;
  num? troco;
  int? metodoPegamento;
  bool? entregar;
  String? endereco;
  String? observacoes;
  List<SacolaModel>? sacola;
  ClientePedidoRequest({
    this.subtotal,
    this.taxaEntrega,
    this.troco,
    this.metodoPegamento,
    this.entregar,
    this.endereco,
    this.observacoes,
    List<SacolaModel>? sacola,
  }) : sacola = sacola ?? [];

  ClientePedidoRequest copyWith({
    num? subtotal,
    num? taxaEntrega,
    num? troco,
    int? metodoPegamento,
    bool? entregar,
    String? endereco,
    String? observacoes,
    List<SacolaModel>? sacola,
  }) {
    return ClientePedidoRequest(
      subtotal: subtotal ?? this.subtotal,
      taxaEntrega: taxaEntrega ?? this.taxaEntrega,
      troco: troco ?? this.troco,
      metodoPegamento: metodoPegamento ?? this.metodoPegamento,
      entregar: entregar ?? this.entregar,
      endereco: endereco ?? this.endereco,
      observacoes: observacoes ?? this.observacoes,
      sacola: sacola ?? this.sacola,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'subtotal': subtotal,
      'taxaEntrega': taxaEntrega,
      'troco': troco,
      'metodoPegamento': metodoPegamento,
      'entregar': entregar,
      'endereco': endereco,
      'observacoes': observacoes,
      'sacola': sacola?.map((x) => x.toMap()).toList(),
    };
  }

  factory ClientePedidoRequest.fromMap(Map<String, dynamic> map) {
    return ClientePedidoRequest(
      subtotal: map['subtotal'] != null ? map['subtotal'] as num : null,
      taxaEntrega: map['taxaEntrega'] != null
          ? map['taxaEntrega'] as num
          : null,
      troco: map['troco'] != null ? map['troco'] as num : null,
      metodoPegamento: map['metodoPegamento'] != null
          ? map['metodoPegamento'] as int
          : null,
      entregar: map['entregar'] != null ? map['entregar'] as bool : null,
      endereco: map['endereco'] != null ? map['endereco'] as String : null,
      observacoes: map['observacoes'] != null
          ? map['observacoes'] as String
          : null,
      sacola: List<SacolaModel>.from(
        (map['sacola'] as List<dynamic>).map<SacolaModel>(
          (x) => SacolaModel.fromMap(x as Map<String, dynamic>),
        ),
      ),
    );
  }

  String toJson() => json.encode(toMap());

  factory ClientePedidoRequest.fromJson(String source) =>
      ClientePedidoRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'ClientePedidoRequest(subtotal: $subtotal, taxaEntrega: $taxaEntrega, troco: $troco, metodoPegamento: $metodoPegamento, entregar: $entregar, endereco: $endereco, observacoes: $observacoes, sacola: $sacola)';
  }

  @override
  bool operator ==(covariant ClientePedidoRequest other) {
    if (identical(this, other)) return true;

    return other.subtotal == subtotal &&
        other.taxaEntrega == taxaEntrega &&
        other.troco == troco &&
        other.metodoPegamento == metodoPegamento &&
        other.entregar == entregar &&
        other.endereco == endereco &&
        other.observacoes == observacoes &&
        listEquals(other.sacola, sacola);
  }

  @override
  int get hashCode {
    return subtotal.hashCode ^
        taxaEntrega.hashCode ^
        troco.hashCode ^
        metodoPegamento.hashCode ^
        entregar.hashCode ^
        endereco.hashCode ^
        observacoes.hashCode ^
        sacola.hashCode;
  }
}
