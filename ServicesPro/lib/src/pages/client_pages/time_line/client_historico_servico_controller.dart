import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/models/client/historico_servico/client_timeline_item.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_repository.dart';
import 'package:servicespro/src/pages/client_pages/time_line/client_historico_servico_state.dart';

class ClientHistoricoServicoController
    extends Cubit<ClientHistoricoServicoState> {
  final ClientHistoricoServicoRepository _repository;

  ClientHistoricoServicoController(this._repository)
    : super(ClientHistoricoServicoInitial());

  Future<ClientTimelineItem> buscarTimeLine(int idPedido) async {
    try {
      emit(ClientHistoricoServicoLoading());
      final response = await _repository.buscarTimeLine(idPedido);

      emit(ClientHistoricoServicoLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(ClientHistoricoServicoFailure(errorMessage: e.message));
      return ClientTimelineItem();
    }
  }

  Future<void> cancelarServico(int idPedido) async {
    try {
      emit(ClientHistoricoServicoLoading());
      await _repository.cancelarServico(idPedido);

      emit(ClientHistoricoServicoSuccess());
    } on RepositoryException catch (e) {
      emit(ClientHistoricoServicoFailure(errorMessage: e.message));
    }
  }
}
