// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class PedidosModel {
  int? pedidoId;
  int? pedidoNumero;
  int? produtoId;
  String? produtoNome;
  String? produtosDescricao;
  String? pedidoStatus;
  num? produtoPreco;
  String? tempoEstimado;
  DateTime? horaEntrega;
  String? nomeMotorista;
  bool? favorito;
  int? quantidade;
  PedidosModel({
    this.pedidoId,
    this.pedidoNumero,
    this.produtoId,
    this.produtoNome,
    this.produtosDescricao,
    this.pedidoStatus,
    this.produtoPreco,
    this.tempoEstimado,
    this.horaEntrega,
    this.nomeMotorista,
    this.favorito,
    this.quantidade,
  });

  PedidosModel copyWith({
    int? pedidoId,
    int? pedidoNumero,
    int? produtoId,
    String? produtoNome,
    String? produtosDescricao,
    String? pedidoStatus,
    num? produtoPreco,
    String? tempoEstimado,
    DateTime? horaEntrega,
    String? nomeMotorista,
    bool? favorito,
    int? quantidade,
  }) {
    return PedidosModel(
      pedidoId: pedidoId ?? this.pedidoId,
      pedidoNumero: pedidoNumero ?? this.pedidoNumero,
      produtoId: produtoId ?? this.produtoId,
      produtoNome: produtoNome ?? this.produtoNome,
      produtosDescricao: produtosDescricao ?? this.produtosDescricao,
      pedidoStatus: pedidoStatus ?? this.pedidoStatus,
      produtoPreco: produtoPreco ?? this.produtoPreco,
      tempoEstimado: tempoEstimado ?? this.tempoEstimado,
      horaEntrega: horaEntrega ?? this.horaEntrega,
      nomeMotorista: nomeMotorista ?? this.nomeMotorista,
      favorito: favorito ?? this.favorito,
      quantidade: quantidade ?? this.quantidade,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pedidoId': pedidoId,
      'pedidoNumero': pedidoNumero,
      'produtoId': produtoId,
      'produtoNome': produtoNome,
      'produtosDescricao': produtosDescricao,
      'pedidoStatus': pedidoStatus,
      'produtoPreco': produtoPreco,
      'tempoEstimado': tempoEstimado,
      'horaEntrega': horaEntrega != null
          ? "${horaEntrega!.year.toString().padLeft(4, '0')}-"
                "${horaEntrega?.month.toString().padLeft(2, '0')}-"
                "${horaEntrega?.day.toString().padLeft(2, '0')}"
          : null,
      'nomeMotorista': nomeMotorista,
      'favorito': favorito,
      'quantidade': quantidade,
    };
  }

  factory PedidosModel.fromMap(Map<String, dynamic> map) {
    return PedidosModel(
      pedidoId: map['pedidoId'] != null ? map['pedidoId'] as int : null,
      pedidoNumero: map['pedidoNumero'] != null
          ? map['pedidoNumero'] as int
          : null,
      produtoId: map['produtoId'] != null ? map['produtoId'] as int : null,
      produtoNome: map['produtoNome'] != null
          ? map['produtoNome'] as String
          : null,
      produtosDescricao: map['produtosDescricao'] != null
          ? map['produtosDescricao'] as String
          : null,
      pedidoStatus: map['pedidoStatus'] != null
          ? map['pedidoStatus'] as String
          : null,
      produtoPreco: map['produtoPreco'] != null
          ? map['produtoPreco'] as num
          : null,
      tempoEstimado: map['tempoEstimado'] ?? "",
      horaEntrega: map['horaEntrega'] != null
          ? DateTime.parse(map['horaEntrega'])
          : null,
      nomeMotorista: map['nomeMotorista'] != null
          ? map['nomeMotorista'] as String
          : null,
      favorito: map['favorito'] != null ? map['favorito'] as bool : null,
      quantidade: map['quantidade'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory PedidosModel.fromJson(String source) =>
      PedidosModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'PedidosModel(pedidoId: $pedidoId, pedidoNumero: $pedidoNumero, produtoId: $produtoId, produtoNome: $produtoNome, produtosDescricao: $produtosDescricao, pedidoStatus: $pedidoStatus, produtoPreco: $produtoPreco, tempoEstimado: $tempoEstimado, horaEntrega: $horaEntrega, nomeMotorista: $nomeMotorista, favorito: $favorito, quantidade: $quantidade)';
  }

  @override
  bool operator ==(covariant PedidosModel other) {
    if (identical(this, other)) return true;

    return other.pedidoId == pedidoId &&
        other.pedidoNumero == pedidoNumero &&
        other.produtoId == produtoId &&
        other.produtoNome == produtoNome &&
        other.produtosDescricao == produtosDescricao &&
        other.pedidoStatus == pedidoStatus &&
        other.produtoPreco == produtoPreco &&
        other.tempoEstimado == tempoEstimado &&
        other.horaEntrega == horaEntrega &&
        other.nomeMotorista == nomeMotorista &&
        other.favorito == favorito &&
        other.quantidade == quantidade;
  }

  @override
  int get hashCode {
    return pedidoId.hashCode ^
        pedidoNumero.hashCode ^
        produtoId.hashCode ^
        produtoNome.hashCode ^
        produtosDescricao.hashCode ^
        pedidoStatus.hashCode ^
        produtoPreco.hashCode ^
        tempoEstimado.hashCode ^
        horaEntrega.hashCode ^
        nomeMotorista.hashCode ^
        favorito.hashCode ^
        quantidade.hashCode;
  }
}
