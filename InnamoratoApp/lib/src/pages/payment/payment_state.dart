sealed class PaymentState {
  const PaymentState();

  bool get isInitial => this is PaymentInitial;
  bool get isLoading => this is PaymentLoading;
  bool get isLoaded => this is PaymentLoaded;
  bool get isSuccess => this is PaymentSuccess;
  bool get isFailure => this is PaymentFailure;
}

class PaymentInitial extends PaymentState {
  const PaymentInitial();
}

class PaymentLoading extends PaymentState {
  const PaymentLoading();
}

class PaymentLoaded extends PaymentState {
  PaymentLoaded();
}

class PaymentSuccess extends PaymentState {
  const PaymentSuccess();
}

class PaymentFailure extends PaymentState {
  final String? errorMessage;

  const PaymentFailure({this.errorMessage});
}
