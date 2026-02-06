sealed class ModalidadeState {
  const ModalidadeState();

  bool get isInitial => this is ModalidadeInitial;
  bool get isLoading => this is ModalidadeLoading;
  bool get isLoaded => this is ModalidadeLoaded;
  bool get isSuccess => this is ModalidadeSuccess;
  bool get isFailure => this is ModalidadeFailure;
}

class ModalidadeInitial extends ModalidadeState {
  const ModalidadeInitial();
}

class ModalidadeLoading extends ModalidadeState {
  const ModalidadeLoading();
}

class ModalidadeLoaded extends ModalidadeState {
  ModalidadeLoaded();
}

class ModalidadeSuccess extends ModalidadeState {
  const ModalidadeSuccess();
}

class ModalidadeFailure extends ModalidadeState {
  final String? errorMessage;

  const ModalidadeFailure({this.errorMessage});
}
