sealed class HomeState {
  const HomeState();

  bool get isInitial => this is HomeInitial;
  bool get isLoading => this is HomeLoading;
  bool get isLoaded => this is HomeLoaded;
  bool get isSuccess => this is HomeSuccess;
  bool get isFailure => this is HomeFailure;
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  HomeLoaded();
}

class HomeSuccess extends HomeState {
  const HomeSuccess();
}

class HomeFailure extends HomeState {
  final String? errorMessage;

  const HomeFailure({this.errorMessage});
}
