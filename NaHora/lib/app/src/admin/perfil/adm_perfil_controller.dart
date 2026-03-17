import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_repository.dart';
import 'package:nahora/app/src/admin/perfil/adm_perfil_state.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';

class AdmPerfilController extends Cubit<AdmPerfilState> {
  final AdmPerfilRepository _repository;
  AdmPerfilController(this._repository) : super(AdmPerfilState.initial());

  Future<UsuarioModel> editarInformacoes(String nome, String senha) async {
    try {
      emit(state.copyWith(status: AdmPerfilStatus.loading));

      final response = await _repository.editarInformacoesADM(nome, senha);

      emit(state.copyWith(status: AdmPerfilStatus.success));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: AdmPerfilStatus.failure,
          errorMessage: e.message,
        ),
      );
      return UsuarioModel();
    }
  }
}
