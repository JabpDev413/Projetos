import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/models/pagamento_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/pagamento/models/cliente_pedido_request.dart';
import 'package:nahora/app/src/client/page/pagamento/models/gerar_pix_request.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_repository.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_state.dart';

class PagamentoController extends Cubit<PagamentoState> {
  final PagamentoRepository _repository;
  PagamentoController(this._repository) : super(PagamentoState.initial());

  Future<List<PagamentoModel>> listarMetodosPagamento() async {
    try {
      emit(state.copyWith(status: PagamentoStatus.loading));

      final response = await _repository.listarMetodosPagamento();

      emit(state.copyWith(status: PagamentoStatus.loaded));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentoStatus.failure,
          errorMessage: e.message,
        ),
      );
      return [];
    }
  }

  Future<bool> statusPix(int paymentId) async {
    try {
      emit(state.copyWith(status: PagamentoStatus.loading));

      final response = await _repository.statusPix(paymentId);

      emit(state.copyWith(status: PagamentoStatus.loaded));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentoStatus.failure,
          errorMessage: e.message,
        ),
      );
      return false;
    }
  }

  Future<void> gerarPix(double valor) async {
    try {
      emit(state.copyWith(status: PagamentoStatus.loading));

      GerarPixRequest request = GerarPixRequest(
        descricao: "Pedido",
        valor: valor,
      );

      final response = await _repository.gerarPix(request);

      emit(
        state.copyWith(
          status: PagamentoStatus.loaded,
          gerarPixResponse: response,
        ),
      );
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentoStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  Future<void> criarPedido(ClientePedidoRequest request) async {
    try {
      emit(state.copyWith(status: PagamentoStatus.loading));

      await _repository.realizarPedido(request);

      emit(state.copyWith(status: PagamentoStatus.success));
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: PagamentoStatus.failure,
          errorMessage: e.message,
        ),
      );
    }
  }

  List<SacolaModel> getSacola() {
    return List<SacolaModel>.from(state.sacola ?? []);
  }

  void setSacola(List<SacolaModel> novaSacola) {
    emit(state.copyWith(sacola: List<SacolaModel>.from(novaSacola)));
  }
}
