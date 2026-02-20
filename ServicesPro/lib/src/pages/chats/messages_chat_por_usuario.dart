// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class MessagesChatPorUsuario {
  int? idMessage;
  int? idFrom;
  String? nomeFrom;
  int? qtdeVisualizados;
  MessagesChatPorUsuario({
    this.idMessage,
    this.idFrom,
    this.nomeFrom,
    this.qtdeVisualizados,
  });

  MessagesChatPorUsuario copyWith({
    int? idMessage,
    int? idFrom,
    String? nomeFrom,
    int? qtdeVisualizados,
  }) {
    return MessagesChatPorUsuario(
      idMessage: idMessage ?? this.idMessage,
      idFrom: idFrom ?? this.idFrom,
      nomeFrom: nomeFrom ?? this.nomeFrom,
      qtdeVisualizados: qtdeVisualizados ?? this.qtdeVisualizados,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'idMessage': idMessage,
      'idFrom': idFrom,
      'nomeFrom': nomeFrom,
      'qtdeVisualizados': qtdeVisualizados,
    };
  }

  factory MessagesChatPorUsuario.fromMap(Map<String, dynamic> map) {
    return MessagesChatPorUsuario(
      idMessage: map['idMessage'] ?? 0,
      idFrom: map['idFrom'] ?? 0,
      nomeFrom: map['nomeFrom'] ?? "",
      qtdeVisualizados: map['qtdeVisualizados'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory MessagesChatPorUsuario.fromJson(String source) =>
      MessagesChatPorUsuario.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'MessagesChatPorUsuario(idMessage: $idMessage, idFrom: $idFrom, nomeFrom: $nomeFrom, qtdeVisualizados: $qtdeVisualizados)';
  }

  @override
  bool operator ==(covariant MessagesChatPorUsuario other) {
    if (identical(this, other)) return true;

    return other.idMessage == idMessage &&
        other.idFrom == idFrom &&
        other.nomeFrom == nomeFrom &&
        other.qtdeVisualizados == qtdeVisualizados;
  }

  @override
  int get hashCode {
    return idMessage.hashCode ^
        idFrom.hashCode ^
        nomeFrom.hashCode ^
        qtdeVisualizados.hashCode;
  }
}
