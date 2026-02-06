sealed class ProdutoState {
  const ProdutoState();

  bool get isInitial => this is ProdutoInitial;
  bool get isLoading => this is ProdutoLoading;
  bool get isLoaded => this is ProdutoLoaded;
  bool get isSuccess => this is ProdutoSuccess;
  bool get isFailure => this is ProdutoFailure;
}

class ProdutoInitial extends ProdutoState {
  const ProdutoInitial();
}

class ProdutoLoading extends ProdutoState {
  const ProdutoLoading();
}

class ProdutoLoaded extends ProdutoState {
  ProdutoLoaded();
}

class ProdutoSuccess extends ProdutoState {
  const ProdutoSuccess();
}

class ProdutoFailure extends ProdutoState {
  final String? errorMessage;

  const ProdutoFailure({this.errorMessage});
}
