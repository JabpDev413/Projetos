import 'package:match/match.dart';
import 'package:nahora/app/src/admin/dashboard/models/adm_pedidos_model.dart';

part 'dashboard_state.g.dart';

@match
enum DashboardStatus { initial, loading, loaded, refresh, failure, success }

class DashboardState {
  final DashboardStatus status;
  final String? errorMessage;
  final List<AdmPedidosModel>? pedidos;

  DashboardState.initial()
    : status = DashboardStatus.initial,
      errorMessage = null,
      pedidos = [];

  DashboardState({required this.status, this.errorMessage, this.pedidos});

  DashboardState copyWith({
    DashboardStatus? status,
    String? errorMessage,
    List<AdmPedidosModel>? pedidos,
  }) {
    return DashboardState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      pedidos: pedidos ?? this.pedidos,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, pedidos];
  }
}
