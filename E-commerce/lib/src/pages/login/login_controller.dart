import 'package:bloc/bloc.dart';
import 'package:ecommerce/src/dto/request/usuario_login_dto_request.dart';
import 'package:ecommerce/src/pages/login/login_repository.dart';
import 'package:ecommerce/src/pages/login/login_state.dart';

class LoginController extends Cubit<LoginState> {
  final LoginRepository repository;
  LoginController(this.repository) : super(LoginState.initial());

  Future<void> login(UsuarioLoginDtoRequest body) async {
    emit(state.copyWith(status: LoginStatus.loading));

    try {
      // Simulação de registro (substitua pela lógica real de registro)
      final response = await repository.login(body);

      // Se o registro for bem-sucedido
      emit(state.copyWith(status: LoginStatus.success, userToken: response));
    } catch (e) {
      // Se ocorrer um erro durante o registro
      emit(
        state.copyWith(status: LoginStatus.error, errorMessage: e.toString()),
      );
    }
  }
}
