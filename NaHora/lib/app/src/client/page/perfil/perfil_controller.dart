import 'dart:developer';

import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_repository.dart';
import 'package:nahora/app/src/client/page/perfil/perfil_state.dart';

class PerfilController extends Cubit<PerfilState> {
  final PerfilRepository _repository;
  PerfilController(this._repository) : super(PerfilState.initial());

  Future<Map<String, dynamic>> editarInformacoesUsuario(
    String nome,
    String endereco,
    String telefone,
  ) async {
    try {
      emit(state.copyWith(status: PerfilStatus.loading));

      final response = await _repository.editarInformacoesUsuario(
        nome,
        endereco,
        telefone,
      );

      emit(state.copyWith(status: PerfilStatus.loaded));
      return response;
    } on RepositoryException catch (e, s) {
      log(
        "ErrorExceptionControllerEditarInformacoesUsuario: $e \n Stracktrace: $s",
      );
      emit(state.copyWith(status: PerfilStatus.failure));
      return {};
    }
  }
}
