import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:match/match.dart';

@match
enum LoginStatus { initial, loading, success, error, loaded }

class LoginState {
  final LoginStatus status;
  final String? errorMessage;
  final UserTokenDtoResponse? userToken;

  LoginState.initial()
    : status = LoginStatus.initial,
      errorMessage = null,
      userToken = null;

  LoginState({required this.status, this.errorMessage, this.userToken});

  LoginState copyWith({
    LoginStatus? status,
    String? errorMessage,
    UserTokenDtoResponse? userToken,
  }) {
    return LoginState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      userToken: userToken ?? this.userToken,
    );
  }

  @override
  String toString() =>
      'LoginState(status: $status, errorMessage: $errorMessage, userToken: $userToken)';

  List<Object?> get props {
    return [status, errorMessage, userToken];
  }
}
