import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_repository.dart';
import 'package:nahora/app/src/client/page/registrar/registrar_state.dart';

class RegistrarController extends Cubit<RegistrarState> {
  final RegistrarRepository _repository;
  RegistrarController(this._repository) : super(RegistrarState.initial());

  Future<Map<String, dynamic>> registrar(UsuarioModel usuarioModel) async {
    try {
      emit(state.copyWith(status: RegistrarStatus.loading));

      final response = await _repository.registrar(usuarioModel);

      emit(state.copyWith(status: RegistrarStatus.success));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(
          status: RegistrarStatus.failure,
          errorMessage: e.message,
        ),
      );
      return {};
    }
  }

  int get totalItens =>
      state.sacola?.fold(0, (total, item) => total! + item.quantidade) ?? 0;

  double get valorTotal =>
      state.sacola?.fold(
        0.0,
        (total, item) => total! + (item.preco * item.quantidade),
      ) ??
      0.0;

  void setSacola(List<SacolaModel> novaSacola) {
    emit(state.copyWith(sacola: List<SacolaModel>.from(novaSacola)));
  }
}
