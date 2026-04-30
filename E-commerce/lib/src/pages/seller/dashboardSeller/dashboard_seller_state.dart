// ignore_for_file: public_member_api_docs, sort_constructors_first
enum DashboardSellerStatus { initial, loading, loaded, success, failure }

class DashboardSellerState {
  final DashboardSellerStatus status;
  final String? errorMessage;

  DashboardSellerState.initial()
    : status = DashboardSellerStatus.initial,
      errorMessage = null;

  DashboardSellerState({required this.status, this.errorMessage});

  DashboardSellerState copyWith({
    DashboardSellerStatus? status,
    String? errorMessage,
  }) {
    return DashboardSellerState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }

  List<Object?> get props => [status, errorMessage];
}
