sealed class ClientPerfilState {
  const ClientPerfilState();

  bool get isInitial => this is ClientPerfilInitial;
  bool get isLoading => this is ClientPerfilLoading;
  bool get isLoaded => this is ClientPerfilLoaded;
  bool get isSuccess => this is ClientPerfilSuccess;
  bool get isFailure => this is ClientPerfilFailure;
}

class ClientPerfilInitial extends ClientPerfilState {
  const ClientPerfilInitial();
}

class ClientPerfilLoading extends ClientPerfilState {
  const ClientPerfilLoading();
}

class ClientPerfilLoaded extends ClientPerfilState {
  ClientPerfilLoaded();
}

class ClientPerfilSuccess extends ClientPerfilState {
  const ClientPerfilSuccess();
}

class ClientPerfilFailure extends ClientPerfilState {
  final String? errorMessage;

  const ClientPerfilFailure({this.errorMessage});
}
