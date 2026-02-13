import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/exceptions/repository_exception.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_repository.dart';
import 'package:servicespro/src/pages/client_pages/client_perfil/client_perfil_state.dart';

class ClientPerfilController extends Cubit<ClientPerfilState> {
  final ClientPerfilRepository _repository;

  ClientPerfilController(this._repository) : super(ClientPerfilInitial());

  Future<void> cancelarPerfilervico(
    String nome,
    String email,
    String telefone,
    String endereco,
    String foto,
  ) async {
    try {
      emit(ClientPerfilLoading());
      await _repository.salvarDadosEditados(
        email,
        nome,
        telefone,
        endereco,
        foto,
      );

      emit(ClientPerfilLoaded());
    } on RepositoryException catch (e) {
      emit(ClientPerfilFailure(errorMessage: e.message));
    }
  }
}
