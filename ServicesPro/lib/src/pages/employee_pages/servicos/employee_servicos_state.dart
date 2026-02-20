sealed class EmployeeServicosState {
  const EmployeeServicosState();

  bool get isInitial => this is EmployeeServicosInitial;
  bool get isLoading => this is EmployeeServicosLoading;
  bool get isLoaded => this is EmployeeServicosLoaded;
  bool get isSuccess => this is EmployeeServicosSuccess;
  bool get isFailure => this is EmployeeServicosFailure;
}

class EmployeeServicosInitial extends EmployeeServicosState {
  const EmployeeServicosInitial();
}

class EmployeeServicosLoading extends EmployeeServicosState {
  const EmployeeServicosLoading();
}

class EmployeeServicosLoaded extends EmployeeServicosState {
  EmployeeServicosLoaded();
}

class EmployeeServicosSuccess extends EmployeeServicosState {
  const EmployeeServicosSuccess();
}

class EmployeeServicosFailure extends EmployeeServicosState {
  final String? errorMessage;

  const EmployeeServicosFailure({this.errorMessage});
}
