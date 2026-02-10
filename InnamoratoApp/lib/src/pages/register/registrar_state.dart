sealed class RegistrarState {
  const RegistrarState();

  bool get isInitial => this is RegistrarInitial;
  bool get isLoading => this is RegistrarLoading;
  bool get isLoaded => this is RegistrarLoaded;
  bool get isSuccess => this is RegistrarSuccess;
  bool get isFailure => this is RegistrarFailure;
}

class RegistrarInitial extends RegistrarState {
  const RegistrarInitial();
}

class RegistrarLoading extends RegistrarState {
  const RegistrarLoading();
}

class RegistrarLoaded extends RegistrarState {
  RegistrarLoaded();
}

class RegistrarSuccess extends RegistrarState {
  const RegistrarSuccess();
}

class RegistrarFailure extends RegistrarState {
  final String? errorMessage;

  const RegistrarFailure({this.errorMessage});
}
