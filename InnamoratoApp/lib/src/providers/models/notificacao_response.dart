// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificacaoResponse {
  String? notificacao;
  String? usuarioFrom;
  NotificacaoResponse({this.notificacao, this.usuarioFrom});

  NotificacaoResponse copyWith({String? notificacao, String? usuarioFrom}) {
    return NotificacaoResponse(
      notificacao: notificacao ?? this.notificacao,
      usuarioFrom: usuarioFrom ?? this.usuarioFrom,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'notificacao': notificacao,
      'usuarioFrom': usuarioFrom,
    };
  }

  factory NotificacaoResponse.fromMap(Map<String, dynamic> map) {
    return NotificacaoResponse(
      notificacao: map['notificacao'] ?? "",
      usuarioFrom: map['usuarioFrom'] ?? "",
    );
  }

  String toJson() => json.encode(toMap());

  factory NotificacaoResponse.fromJson(String source) =>
      NotificacaoResponse.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() =>
      'NotificacaoResponse(notificacao: $notificacao, usuarioFrom: $usuarioFrom)';

  @override
  bool operator ==(covariant NotificacaoResponse other) {
    if (identical(this, other)) return true;

    return other.notificacao == notificacao && other.usuarioFrom == usuarioFrom;
  }

  @override
  int get hashCode => notificacao.hashCode ^ usuarioFrom.hashCode;
}
