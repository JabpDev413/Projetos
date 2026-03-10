import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/notificacao_model.dart';

part 'notificacao_state.g.dart';

@match
enum NotificacaoStatus { initial, loading, loaded, refresh, failure, success }

class NotificacaoState {
  final NotificacaoStatus status;
  final String? errorMessage;
  final List<NotificacaoModel>? notificacoes;

  NotificacaoState.initial()
    : status = NotificacaoStatus.initial,
      errorMessage = null,
      notificacoes = [];

  NotificacaoState({
    required this.status,
    this.errorMessage,
    this.notificacoes,
  });

  NotificacaoState copyWith({
    NotificacaoStatus? status,
    String? errorMessage,
    List<NotificacaoModel>? notificacoes,
  }) {
    return NotificacaoState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      notificacoes: notificacoes ?? this.notificacoes,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, notificacoes];
  }
}
