// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class NotificacaoModel {
  String? notificacao;
  NotificacaoModel({this.notificacao});

  NotificacaoModel copyWith({String? notificacao}) {
    return NotificacaoModel(notificacao: notificacao ?? this.notificacao);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{'notificacao': notificacao};
  }

  factory NotificacaoModel.fromMap(Map<String, dynamic> map) {
    return NotificacaoModel(notificacao: map['notificacao'] ?? "");
  }

  String toJson() => json.encode(toMap());

  factory NotificacaoModel.fromJson(String source) =>
      NotificacaoModel.fromMap(json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'NotificacaoModel(notificacao: $notificacao)';

  @override
  bool operator ==(covariant NotificacaoModel other) {
    if (identical(this, other)) return true;

    return other.notificacao == notificacao;
  }

  @override
  int get hashCode => notificacao.hashCode;
}
