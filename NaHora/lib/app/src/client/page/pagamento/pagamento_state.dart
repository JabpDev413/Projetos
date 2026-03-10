import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/pagamento/models/gerar_pix_response.dart';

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
  final GerarPixResponse? gerarPixResponse;

  PagamentoState.initial()
    : status = PagamentoStatus.initial,
      errorMessage = null,
      sacola = [],
      gerarPixResponse = GerarPixResponse();

  PagamentoState({
    required this.status,
    this.errorMessage,
    this.sacola,
    this.gerarPixResponse,
  });

  PagamentoState copyWith({
    PagamentoStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
    GerarPixResponse? gerarPixResponse,
  }) {
    return PagamentoState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
      gerarPixResponse: gerarPixResponse ?? this.gerarPixResponse,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola, gerarPixResponse];
  }
}
