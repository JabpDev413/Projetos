sealed class ClientCriarPedidoState {
  const ClientCriarPedidoState();

  bool get isInitial => this is ClientCriarPedidoInitial;
  bool get isLoading => this is ClientCriarPedidoLoading;
  bool get isLoaded => this is ClientCriarPedidoLoaded;
  bool get isSuccess => this is ClientCriarPedidoSuccess;
  bool get isFailure => this is ClientCriarPedidoFailure;
}

class ClientCriarPedidoInitial extends ClientCriarPedidoState {
  const ClientCriarPedidoInitial();
}

class ClientCriarPedidoLoading extends ClientCriarPedidoState {
  const ClientCriarPedidoLoading();
}

class ClientCriarPedidoLoaded extends ClientCriarPedidoState {
  ClientCriarPedidoLoaded();
}

class ClientCriarPedidoSuccess extends ClientCriarPedidoState {
  const ClientCriarPedidoSuccess();
}

class ClientCriarPedidoFailure extends ClientCriarPedidoState {
  final String? errorMessage;

  const ClientCriarPedidoFailure({this.errorMessage});
}
