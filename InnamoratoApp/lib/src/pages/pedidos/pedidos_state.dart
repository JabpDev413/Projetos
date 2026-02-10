sealed class PedidosState {
  const PedidosState();

  bool get isInitial => this is PedidosInitial;
  bool get isLoading => this is PedidosLoading;
  bool get isLoaded => this is PedidosLoaded;
  bool get isSuccess => this is PedidosSuccess;
  bool get isFailure => this is PedidosFailure;
}

class PedidosInitial extends PedidosState {
  const PedidosInitial();
}

class PedidosLoading extends PedidosState {
  const PedidosLoading();
}

class PedidosLoaded extends PedidosState {
  PedidosLoaded();
}

class PedidosSuccess extends PedidosState {
  const PedidosSuccess();
}

class PedidosFailure extends PedidosState {
  final String? errorMessage;

  const PedidosFailure({this.errorMessage});
}
