// ignore_for_file: public_member_api_docs, sort_constructors_first
enum HomeSellerStatus { initial, loading, loaded, success, failure }

class HomeSellerState {
  final HomeSellerStatus status;
  final String? errorMessage;

  HomeSellerState.initial()
    : status = HomeSellerStatus.initial,
      errorMessage = null;

  HomeSellerState({required this.status, this.errorMessage});

  HomeSellerState copyWith({HomeSellerStatus? status, String? errorMessage}) {
    return HomeSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props => [status, errorMessage];
}
