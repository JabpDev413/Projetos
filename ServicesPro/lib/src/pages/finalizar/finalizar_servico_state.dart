sealed class FinalizarServicoState {
  const FinalizarServicoState();

  bool get isInitial => this is FinalizarServicoInitial;
  bool get isLoading => this is FinalizarServicoLoading;
  bool get isLoaded => this is FinalizarServicoLoaded;
  bool get isSuccess => this is FinalizarServicoSuccess;
  bool get isFailure => this is FinalizarServicoFailure;
}

class FinalizarServicoInitial extends FinalizarServicoState {
  const FinalizarServicoInitial();
}

class FinalizarServicoLoading extends FinalizarServicoState {
  const FinalizarServicoLoading();
}

class FinalizarServicoLoaded extends FinalizarServicoState {
  FinalizarServicoLoaded();
}

class FinalizarServicoSuccess extends FinalizarServicoState {
  const FinalizarServicoSuccess();
}

class FinalizarServicoFailure extends FinalizarServicoState {
  final String? errorMessage;

  const FinalizarServicoFailure({this.errorMessage});
}
