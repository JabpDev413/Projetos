import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/login/login_repository.dart';
import 'package:nahora/app/src/client/page/login/login_state.dart';

class LoginController extends Cubit<LoginState> {
  final LoginRepository _repository;
  LoginController(this._repository) : super(LoginState.initial());

  Future<UsuarioModel> login(String email, String password) async {
    try {
      emit(state.copyWith(status: LoginStatus.loading));

      final response = await _repository.login(email, password);

      emit(state.copyWith(status: LoginStatus.success));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: LoginStatus.failure, errorMessage: e.message),
      );
      return UsuarioModel();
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
