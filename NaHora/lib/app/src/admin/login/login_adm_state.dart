import 'package:match/match.dart';

part 'login_adm_state.g.dart';

@match
enum LoginAdmStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  success,
  atualizaSacola,
  removerProduto,
}

class LoginAdmState {
  final LoginAdmStatus status;
  final String? errorMessage;

  LoginAdmState.initial()
    : status = LoginAdmStatus.initial,
      errorMessage = null;

  LoginAdmState({required this.status, this.errorMessage});

  LoginAdmState copyWith({LoginAdmStatus? status, String? errorMessage}) {
    return LoginAdmState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props {
    return [status, errorMessage];
  }
}
