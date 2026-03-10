import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';

part 'registrar_state.g.dart';

@match
enum RegistrarStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class RegistrarState {
  final RegistrarStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;

  RegistrarState.initial()
    : status = RegistrarStatus.initial,
      errorMessage = null,
      sacola = [];

  RegistrarState({required this.status, this.errorMessage, this.sacola});

  RegistrarState copyWith({
    RegistrarStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
  }) {
    return RegistrarState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola];
  }
}
