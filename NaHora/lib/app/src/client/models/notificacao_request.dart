// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificacaoRequest {
  String? notificacao;
  String? usuarioTo;
  String? type;
  int? pedidoId;
  NotificacaoRequest({
    this.notificacao,
    this.usuarioTo,
    this.type,
    this.pedidoId,
  });

  NotificacaoRequest copyWith({
    String? notificacao,
    String? usuarioTo,
    String? type,
    int? pedidoId,
  }) {
    return NotificacaoRequest(
      notificacao: notificacao ?? this.notificacao,
      usuarioTo: usuarioTo ?? this.usuarioTo,
      type: type ?? this.type,
      pedidoId: pedidoId ?? this.pedidoId,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificacao': notificacao,
      'usuarioTo': usuarioTo,
      'type': type,
      'pedidoId': pedidoId,
    };
  }

  factory NotificacaoRequest.fromMap(Map<String, dynamic> map) {
    return NotificacaoRequest(
      notificacao: map['notificacao'] ?? "",
      usuarioTo: map['usuarioTo'] ?? "",
      type: map['type'] ?? "",
      pedidoId: map['pedidoId'] ?? 0,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificacaoRequest.fromJson(String source) =>
      NotificacaoRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'NotificacaoRequest(notificacao: $notificacao, usuarioTo: $usuarioTo, type: $type, pedidoId: $pedidoId)';
  }

  @override
  bool operator ==(covariant NotificacaoRequest other) {
    if (identical(this, other)) return true;

    return other.notificacao == notificacao &&
        other.usuarioTo == usuarioTo &&
        other.type == type &&
        other.pedidoId == pedidoId;
  }

  @override
  int get hashCode {
    return notificacao.hashCode ^
        usuarioTo.hashCode ^
        type.hashCode ^
        pedidoId.hashCode;
  }
}
