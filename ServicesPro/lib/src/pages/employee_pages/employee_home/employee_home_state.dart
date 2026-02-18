sealed class EmployeeHomeState {
  const EmployeeHomeState();

  bool get isInitial => this is EmployeeHomeInitial;
  bool get isLoading => this is EmployeeHomeLoading;
  bool get isLoaded => this is EmployeeHomeLoaded;
  bool get isSuccess => this is EmployeeHomeSuccess;
  bool get isFailure => this is EmployeeHomeFailure;
}

class EmployeeHomeInitial extends EmployeeHomeState {
  const EmployeeHomeInitial();
}

class EmployeeHomeLoading extends EmployeeHomeState {
  const EmployeeHomeLoading();
}

class EmployeeHomeLoaded extends EmployeeHomeState {
  EmployeeHomeLoaded();
}

class EmployeeHomeSuccess extends EmployeeHomeState {
  const EmployeeHomeSuccess();
}

class EmployeeHomeFailure extends EmployeeHomeState {
  final String? errorMessage;

  const EmployeeHomeFailure({this.errorMessage});
}
