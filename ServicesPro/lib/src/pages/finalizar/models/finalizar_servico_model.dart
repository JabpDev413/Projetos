// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

class FinalizarServicoModel {
  int? idPedido;
  String? obervacao;
  int? avaliacao;
  List<String?>? file;
  FinalizarServicoModel({
    this.idPedido,
    this.obervacao,
    this.avaliacao,
    this.file,
  });

  FinalizarServicoModel copyWith({
    int? idPedido,
    String? obervacao,
    int? avaliacao,
    List<String?>? file,
  }) {
    return FinalizarServicoModel(
      idPedido: idPedido ?? this.idPedido,
      obervacao: obervacao ?? this.obervacao,
      avaliacao: avaliacao ?? this.avaliacao,
      file: file ?? this.file,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idPedido': idPedido,
      'obervacao': obervacao,
      'avaliacao': avaliacao,
      'file': file,
    };
  }

  factory FinalizarServicoModel.fromMap(Map<String, dynamic> map) {
    return FinalizarServicoModel(
      idPedido: map['idPedido'] ?? 0,
      obervacao: map['obervacao'] ?? "",
      avaliacao: map['avaliacao'] ?? 0,
      file: map['file'] ?? {},
    );
  }

  String toJson() => json.encode(toMap());

  factory FinalizarServicoModel.fromJson(String source) =>
      FinalizarServicoModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'FinalizarServicoModel(idPedido: $idPedido, obervacao: $obervacao, avaliacao: $avaliacao, file: $file)';
  }

  @override
  bool operator ==(covariant FinalizarServicoModel other) {
    if (identical(this, other)) return true;

    return other.idPedido == idPedido &&
        other.obervacao == obervacao &&
        other.avaliacao == avaliacao &&
        listEquals(other.file, file);
  }

  @override
  int get hashCode {
    return idPedido.hashCode ^
        obervacao.hashCode ^
        avaliacao.hashCode ^
        file.hashCode;
  }
}
