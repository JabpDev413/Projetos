import 'package:ecommerce/src/dto/response/usuario_password_reset_response.dart';
import 'package:match/match.dart';

@match
enum RecuperarSenhaStatus { initial, loading, success, error, loaded }

class RecuperarSenhaState {
  final RecuperarSenhaStatus status;
  final String? errorMessage;
  final UsuarioPasswordResetResponse resetCode;

  RecuperarSenhaState.initial()
    : status = RecuperarSenhaStatus.initial,
      errorMessage = null,
      resetCode = UsuarioPasswordResetResponse(email: '', code: 0);

  RecuperarSenhaState({
    required this.status,
    this.errorMessage,
    required this.resetCode,
  });

  RecuperarSenhaState copyWith({
    RecuperarSenhaStatus? status,
    String? errorMessage,
    UsuarioPasswordResetResponse? resetCode,
  }) {
    return RecuperarSenhaState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      resetCode: resetCode ?? this.resetCode,
    );
  }

  @override
  String toString() =>
      'RecuperarSenhaState(status: $status, errorMessage: $errorMessage, resetCode: $resetCode)';

  List<Object?> get props {
    return [status, errorMessage, resetCode];
  }
}
