// ignore_for_file: public_member_api_docs, sort_constructors_first
enum ConfiguracaoSellerStatus { initial, loading, loaded, success, failure }

class ConfiguracaoSellerState {
  final ConfiguracaoSellerStatus status;
  final String? errorMessage;

  ConfiguracaoSellerState.initial()
    : status = ConfiguracaoSellerStatus.initial,
      errorMessage = null;

  ConfiguracaoSellerState({required this.status, this.errorMessage});

  ConfiguracaoSellerState copyWith({
    ConfiguracaoSellerStatus? status,
    String? errorMessage,
  }) {
    return ConfiguracaoSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props => [status, errorMessage];
}
