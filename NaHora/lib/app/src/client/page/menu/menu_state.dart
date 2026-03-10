import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';

part 'menu_state.g.dart';

@match
enum MenuStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  atualizaSacola,
  removerProduto,
}

class MenuState {
  final MenuStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;

  MenuState.initial()
    : status = MenuStatus.initial,
      errorMessage = null,
      sacola = [];

  MenuState({required this.status, this.errorMessage, this.sacola});

  MenuState copyWith({
    MenuStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
  }) {
    return MenuState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola];
  }
}
