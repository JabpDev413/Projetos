import 'package:match/match.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/home/models/home_response.dart';

part 'home_state.g.dart';

@match
enum HomeStatus {
  initial,
  loading,
  loaded,
  refresh,
  failure,
  atualizaSacola,
  removerProduto,
}

class HomeState {
  final HomeStatus status;
  final String? errorMessage;
  final List<SacolaModel>? sacola;
  final HomeResponse? homeResponse;

  HomeState.initial()
    : status = HomeStatus.initial,
      errorMessage = null,
      homeResponse = null,
      sacola = [];

  HomeState({
    required this.status,
    this.errorMessage,
    this.sacola,
    this.homeResponse,
  });

  HomeState copyWith({
    HomeStatus? status,
    String? errorMessage,
    List<SacolaModel>? sacola,
    HomeResponse? homeResponse,
  }) {
    return HomeState(
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      sacola: sacola ?? this.sacola,
      homeResponse: homeResponse ?? this.homeResponse,
    );
  }

  List<Object?> get props {
    return [status, errorMessage, sacola, homeResponse];
  }
}
