import 'package:match/match.dart';

@match
enum RegisterStatus { initial, loading, success, error, loaded }

class RegisterState {
  final RegisterStatus status;
  final String? errorMessage;

  RegisterState.initial()
    : status = RegisterStatus.initial,
      errorMessage = null;

  RegisterState({required this.status, this.errorMessage});

  RegisterState copyWith({RegisterStatus? status, String? errorMessage}) {
    return RegisterState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  @override
  String toString() =>
      'RegisterState(status: $status, errorMessage: $errorMessage)';

  List<Object?> get props {
    return [status, errorMessage];
  }
}
