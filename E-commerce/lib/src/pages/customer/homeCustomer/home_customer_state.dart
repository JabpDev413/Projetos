// ignore_for_file: public_member_api_docs, sort_constructors_first
enum HomeCustomerStatus { initial, loading, loaded, success, failure }

class HomeCustomerState {
  final HomeCustomerStatus status;
  final String? errorMessage;

  HomeCustomerState.initial()
    : status = HomeCustomerStatus.initial,
      errorMessage = null;

  HomeCustomerState({required this.status, this.errorMessage});

  HomeCustomerState copyWith({
    HomeCustomerStatus? status,
    String? errorMessage,
  }) {
    return HomeCustomerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props => [status, errorMessage];
}
