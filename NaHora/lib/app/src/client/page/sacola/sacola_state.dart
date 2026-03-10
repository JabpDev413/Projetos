import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';

part 'sacola_state.g.dart';

@match
enum SacolaStatus {
  initial,
  loading,
  loaded,
  refresh,
  success,
  failure,
  atualizaSacola,
  removerProduto,
}

class SacolaState {
  final SacolaStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;

  SacolaState.initial()
    : status = SacolaStatus.initial,
      errorMessage = null,
      sacola = [];

  SacolaState({required this.status, this.errorMessage, this.sacola});

  SacolaState copyWith({
    SacolaStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
  }) {
    return SacolaState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola];
  }
}
