import 'package:bloc/bloc.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_repository.dart';
import 'package:ecommerce/src/pages/recuperarSenha/recuperar_senha_state.dart';

class RecuperarSenhaController extends Cubit<RecuperarSenhaState> {
  final RecuperarSenhaRepository repository;
  RecuperarSenhaController(this.repository)
    : super(RecuperarSenhaState.initial());

  Future<void> resetPasswordCode(String email) async {
    emit(state.copyWith(status: RecuperarSenhaStatus.loading));

    try {
      // Simulação de registro (substitua pela lógica real de registro)
      final response = await repository.resetPasswordCode(email);

      // Se o registro for bem-sucedido
      emit(
        state.copyWith(
          status: RecuperarSenhaStatus.success,
          resetCode: response,
        ),
      );
    } catch (e) {
      // Se ocorrer um erro durante o registro
      emit(
        state.copyWith(
          status: RecuperarSenhaStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<bool> verificarCode(String email, int code) async {
    emit(state.copyWith(status: RecuperarSenhaStatus.loading));

    try {
      // Simulação de registro (substitua pela lógica real de registro)
      await repository.verificarCode(email, code);

      // Se o registro for bem-sucedido
      emit(
        state.copyWith(
          status: RecuperarSenhaStatus.success,
          resetCode: state.resetCode,
        ),
      );
      return true;
    } catch (e) {
      // Se ocorrer um erro durante o registro
      emit(
        state.copyWith(
          status: RecuperarSenhaStatus.error,
          errorMessage: e.toString(),
        ),
      );
      return false;
    }
  }

  Future<void> resetPassowrd(String email, String password) async {
    emit(state.copyWith(status: RecuperarSenhaStatus.loading));

    try {
      // Simulação de registro (substitua pela lógica real de registro)
      await repository.resetPassword(email, password);

      // Se o registro for bem-sucedido
      emit(
        state.copyWith(status: RecuperarSenhaStatus.success, resetCode: null),
      );
    } catch (e) {
      // Se ocorrer um erro durante o registro
      emit(
        state.copyWith(
          status: RecuperarSenhaStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
