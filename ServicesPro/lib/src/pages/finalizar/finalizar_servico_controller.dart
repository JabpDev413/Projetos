import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_repository.dart';
import 'package:servicespro/src/pages/finalizar/finalizar_servico_state.dart';
import 'package:servicespro/src/pages/finalizar/models/finalizar_servico_model.dart';

class FinalizarServicoController extends Cubit<FinalizarServicoState> {
  final FinalizarServicoRepository _repository;

  FinalizarServicoController(this._repository)
    : super(FinalizarServicoInitial());

  Future<void> finalizar(FinalizarServicoModel body) async {
    try {
      emit(FinalizarServicoLoading());
      await _repository.finalizar(body);

      emit(FinalizarServicoSuccess());
    } on RepositoryException catch (e) {
      emit(FinalizarServicoFailure(errorMessage: e.message));
    }
  }
}
