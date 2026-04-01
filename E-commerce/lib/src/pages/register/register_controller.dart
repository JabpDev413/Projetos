import 'package:bloc/bloc.dart';
import 'package:ecommerce/src/dto/request/usuario_registro_dto_request.dart';
import 'package:ecommerce/src/pages/register/register_repository.dart';
import 'package:ecommerce/src/pages/register/register_state.dart';

class RegisterController extends Cubit<RegisterState> {
  final RegisterRepository repository;
  RegisterController(this.repository) : super(RegisterState.initial());

  Future<void> register(UsuarioRegistroDtoRequest body) async {
    emit(state.copyWith(status: RegisterStatus.loading));

    try {
      // Simulação de registro (substitua pela lógica real de registro)
      final response = await repository.register(body);

      // Se o registro for bem-sucedido
      emit(state.copyWith(status: RegisterStatus.success, userToken: response));
    } catch (e) {
      // Se ocorrer um erro durante o registro
      emit(
        state.copyWith(
          status: RegisterStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
