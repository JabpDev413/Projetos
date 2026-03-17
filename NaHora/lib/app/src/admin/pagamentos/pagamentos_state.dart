import 'package:match/match.dart';
import 'package:nahora/app/src/admin/pagamentos/models/adm_metodos_pagamento.dart';

part 'pagamentos_state.g.dart';

@match
enum PagamentosStatus { initial, loading, loaded, refresh, failure, success }

class PagamentosState {
  final PagamentosStatus status;
  final String? errorMessage;
  final List<AdmMetodosPagamento>? pagamentos;

  PagamentosState.initial()
    : status = PagamentosStatus.initial,
      errorMessage = null,
      pagamentos = [];

  PagamentosState({required this.status, this.errorMessage, this.pagamentos});

  PagamentosState copyWith({
    PagamentosStatus? status,
    String? errorMessage,
    List<AdmMetodosPagamento>? pagamentos,
  }) {
    return PagamentosState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pagamentos: pagamentos ?? this.pagamentos,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, pagamentos];
  }
}
