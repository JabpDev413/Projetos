import 'package:match/match.dart';

part 'perfil_state.g.dart';

@match
enum PerfilStatus { initial, loading, loaded, refresh, success, failure }

class PerfilState {
  final PerfilStatus status;
  final String? errorMessage;

  PerfilState.initial() : status = PerfilStatus.initial, errorMessage = null;

  PerfilState({required this.status, this.errorMessage});

  PerfilState copyWith({PerfilStatus? status, String? errorMessage}) {
    return PerfilState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props {
    return [status, errorMessage];
  }
}
