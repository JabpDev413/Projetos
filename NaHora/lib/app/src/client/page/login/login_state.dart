import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';

part 'login_state.g.dart';

@match
enum LoginStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class LoginState {
  final LoginStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;

  LoginState.initial()
    : status = LoginStatus.initial,
      errorMessage = null,
      sacola = [];

  LoginState({required this.status, this.errorMessage, this.sacola});

  LoginState copyWith({
    LoginStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
  }) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola];
  }
}
