sealed class ClientHistoricoServicoState {
  const ClientHistoricoServicoState();

  bool get isInitial => this is ClientHistoricoServicoInitial;
  bool get isLoading => this is ClientHistoricoServicoLoading;
  bool get isLoaded => this is ClientHistoricoServicoLoaded;
  bool get isSuccess => this is ClientHistoricoServicoSuccess;
  bool get isFailure => this is ClientHistoricoServicoFailure;
}

class ClientHistoricoServicoInitial extends ClientHistoricoServicoState {
  const ClientHistoricoServicoInitial();
}

class ClientHistoricoServicoLoading extends ClientHistoricoServicoState {
  const ClientHistoricoServicoLoading();
}

class ClientHistoricoServicoLoaded extends ClientHistoricoServicoState {
  ClientHistoricoServicoLoaded();
}

class ClientHistoricoServicoSuccess extends ClientHistoricoServicoState {
  const ClientHistoricoServicoSuccess();
}

class ClientHistoricoServicoFailure extends ClientHistoricoServicoState {
  final String? errorMessage;

  const ClientHistoricoServicoFailure({this.errorMessage});
}
