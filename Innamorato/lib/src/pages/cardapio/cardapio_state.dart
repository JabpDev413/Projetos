sealed class CardapioState {
  const CardapioState();

  bool get isInitial => this is CardapioInitial;
  bool get isLoading => this is CardapioLoading;
  bool get isLoaded => this is CardapioLoaded;
  bool get isSuccess => this is CardapioSuccess;
  bool get isFailure => this is CardapioFailure;
}

class CardapioInitial extends CardapioState {
  const CardapioInitial();
}

class CardapioLoading extends CardapioState {
  const CardapioLoading();
}

class CardapioLoaded extends CardapioState {
  CardapioLoaded();
}

class CardapioSuccess extends CardapioState {
  const CardapioSuccess();
}

class CardapioFailure extends CardapioState {
  final String? errorMessage;

  const CardapioFailure({this.errorMessage});
}
