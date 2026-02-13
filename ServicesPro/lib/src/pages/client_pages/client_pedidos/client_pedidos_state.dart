sealed class ClientPedidosState {
  const ClientPedidosState();

  bool get isInitial => this is ClientPedidosStateInitial;
  bool get isLoading => this is ClientPedidosStateLoading;
  bool get isLoaded => this is ClientPedidosStateLoaded;
  bool get isSuccess => this is ClientPedidosStateSuccess;
  bool get isFailure => this is ClientPedidosStateFailure;
}

class ClientPedidosStateInitial extends ClientPedidosState {
  const ClientPedidosStateInitial();
}

class ClientPedidosStateLoading extends ClientPedidosState {
  const ClientPedidosStateLoading();
}

class ClientPedidosStateLoaded extends ClientPedidosState {
  ClientPedidosStateLoaded();
}

class ClientPedidosStateSuccess extends ClientPedidosState {
  const ClientPedidosStateSuccess();
}

class ClientPedidosStateFailure extends ClientPedidosState {
  final String? errorMessage;

  const ClientPedidosStateFailure({this.errorMessage});
}
