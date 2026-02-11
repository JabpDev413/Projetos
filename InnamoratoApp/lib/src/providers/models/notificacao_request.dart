// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificacaoRequest {
  String? notificacao;
  String? usuarioTo;
  NotificacaoRequest({this.notificacao, required this.usuarioTo});

  NotificacaoRequest copyWith({String? notificacao, String? usuarioTo}) {
    return NotificacaoRequest(
      notificacao: notificacao ?? this.notificacao,
      usuarioTo: usuarioTo ?? this.usuarioTo,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificacao': notificacao,
      'usuarioTo': usuarioTo,
    };
  }

  factory NotificacaoRequest.fromMap(Map<String, dynamic> map) {
    return NotificacaoRequest(
      notificacao: map['notificacao'] ?? "",
      usuarioTo: map['usuarioTo'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificacaoRequest.fromJson(String source) =>
      NotificacaoRequest.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'NotificacaoRequest(notificacao: $notificacao, usuarioTo: $usuarioTo)';

  @override
  bool operator ==(covariant NotificacaoRequest other) {
    if (identical(this, other)) return true;

    return other.notificacao == notificacao && other.usuarioTo == usuarioTo;
  }

  @override
  int get hashCode => notificacao.hashCode ^ usuarioTo.hashCode;
}
