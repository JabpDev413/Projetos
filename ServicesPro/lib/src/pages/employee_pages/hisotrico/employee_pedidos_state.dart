sealed class EmployeePedidosState {
  const EmployeePedidosState();

  bool get isInitial => this is EmployeePedidosStateInitial;
  bool get isLoading => this is EmployeePedidosStateLoading;
  bool get isLoaded => this is EmployeePedidosStateLoaded;
  bool get isSuccess => this is EmployeePedidosStateSuccess;
  bool get isFailure => this is EmployeePedidosStateFailure;
}

class EmployeePedidosStateInitial extends EmployeePedidosState {
  const EmployeePedidosStateInitial();
}

class EmployeePedidosStateLoading extends EmployeePedidosState {
  const EmployeePedidosStateLoading();
}

class EmployeePedidosStateLoaded extends EmployeePedidosState {
  EmployeePedidosStateLoaded();
}

class EmployeePedidosStateSuccess extends EmployeePedidosState {
  const EmployeePedidosStateSuccess();
}

class EmployeePedidosStateFailure extends EmployeePedidosState {
  final String? errorMessage;

  const EmployeePedidosStateFailure({this.errorMessage});
}
