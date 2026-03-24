import 'package:bloc/bloc.dart';
import 'package:nahora/app/core/exceptions/repository_exception.dart';
import 'package:nahora/app/src/admin/login/login_adm_state.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/client/page/login/login_repository.dart';

class LoginAdmController extends Cubit<LoginAdmState> {
  final LoginRepository _repository;
  LoginAdmController(this._repository) : super(LoginAdmState.initial());

  Future<UsuarioModel> login(String email, String password) async {
    try {
      emit(state.copyWith(status: LoginAdmStatus.loading));

      final response = await _repository.login(email, password);

      emit(state.copyWith(status: LoginAdmStatus.success));
      return response;
    } on RepositoryException catch (e) {
      emit(
        state.copyWith(status: LoginAdmStatus.failure, errorMessage: e.message),
      );
      return UsuarioModel();
    }
  }
}
