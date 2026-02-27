import 'package:match/match.dart';
import 'package:nahora/app/src/models/sacola_model.dart';

part 'pagamento_state.g.dart';

@match
enum PagamentoStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class PagamentoState {
  final PagamentoStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;

  PagamentoState.initial()
    : status = PagamentoStatus.initial,
      errorMessage = null,
      sacola = [];

  PagamentoState({required this.status, this.errorMessage, this.sacola});

  PagamentoState copyWith({
    PagamentoStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
  }) {
    return PagamentoState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola];
  }
}
