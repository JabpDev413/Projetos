import 'package:ecommerce/src/dto/response/user_token_dto_response.dart';
import 'package:match/match.dart';

@match
enum RegisterStatus { initial, loading, success, error, loaded }

class RegisterState {
  final RegisterStatus status;
  final String? errorMessage;
  final UserTokenDtoResponse? userToken;

  RegisterState.initial()
    : status = RegisterStatus.initial,
      errorMessage = null,
      userToken = null;

  RegisterState({required this.status, this.errorMessage, this.userToken});

  RegisterState copyWith({
    RegisterStatus? status,
    String? errorMessage,
    UserTokenDtoResponse? userToken,
  }) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      userToken: userToken ?? this.userToken,
    );
  }

  @override
  String toString() =>
      'RegisterState(status: $status, errorMessage: $errorMessage, userToken: $userToken)';

  List<Object?> get props {
    return [status, errorMessage, userToken];
  }
}
