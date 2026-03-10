// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificacaoModel {
  int? pedidoId;
  String? status;
  String? notificacao;
  bool? visualizado;
  NotificacaoModel({
    this.pedidoId,
    this.status,
    this.notificacao,
    this.visualizado,
  });

  NotificacaoModel copyWith({
    int? pedidoId,
    String? status,
    String? notificacao,
    bool? visualizado,
  }) {
    return NotificacaoModel(
      pedidoId: pedidoId ?? this.pedidoId,
      status: status ?? this.status,
      notificacao: notificacao ?? this.notificacao,
      visualizado: visualizado ?? this.visualizado,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'pedidoId': pedidoId,
      'status': status,
      'notificacao': notificacao,
      'visualizado': visualizado,
    };
  }

  factory NotificacaoModel.fromMap(Map<String, dynamic> map) {
    return NotificacaoModel(
      pedidoId: map['pedidoId'] ?? 0,
      status: map['status'] ?? "",
      notificacao: map['notificacao'] ?? "",
      visualizado: map['visualizado'] ?? false,
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificacaoModel.fromJson(String source) =>
      NotificacaoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() {
    return 'NotificacaoModel(pedidoId: $pedidoId, status: $status, notificacao: $notificacao, visualizado: $visualizado)';
  }

  @override
  bool operator ==(covariant NotificacaoModel other) {
    if (identical(this, other)) return true;

    return other.pedidoId == pedidoId &&
        other.status == status &&
        other.notificacao == notificacao &&
        other.visualizado == visualizado;
  }

  @override
  int get hashCode {
    return pedidoId.hashCode ^
        status.hashCode ^
        notificacao.hashCode ^
        visualizado.hashCode;
  }
}
