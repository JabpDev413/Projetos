// ignore_for_file: public_member_api_docs, sort_constructors_first
enum PaymentSellerStatus { initial, loading, loaded, success, failure }

class PaymentSellerState {
  final PaymentSellerStatus status;
  final String? errorMessage;

  PaymentSellerState.initial()
    : status = PaymentSellerStatus.initial,
      errorMessage = null;

  PaymentSellerState({required this.status, this.errorMessage});

  PaymentSellerState copyWith({
    PaymentSellerStatus? status,
    String? errorMessage,
  }) {
    return PaymentSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props => [status, errorMessage];
}
