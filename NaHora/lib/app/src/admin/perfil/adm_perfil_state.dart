import 'package:match/match.dart';

part 'adm_perfil_state.g.dart';

@match
enum AdmPerfilStatus { initial, loading, loaded, refresh, failure, success }

class AdmPerfilState {
  final AdmPerfilStatus status;
  final String? errorMessage;

  AdmPerfilState.initial()
    : status = AdmPerfilStatus.initial,
      errorMessage = null;

  AdmPerfilState({required this.status, this.errorMessage});

  AdmPerfilState copyWith({AdmPerfilStatus? status, String? errorMessage}) {
    return AdmPerfilState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props {
    return [status, errorMessage];
  }
}
