import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_pix.dart';
import 'package:innamoratoapp/src/pages/payment/models/response_pix.dart';
import 'package:innamoratoapp/src/pages/payment/payment_repository.dart';
import 'package:innamoratoapp/src/pages/payment/payment_state.dart';

class PaymentController extends Cubit<PaymentState> {
  final PaymentRepository _paymentRepository;

  PaymentController(this._paymentRepository) : super(PaymentInitial());

  Future<Map<String, dynamic>> buscarStatusPix(int paymentId) async {
    try {
      emit(PaymentLoading());

      final response = await _paymentRepository.buscarStatusPix(paymentId);

      emit(PaymentLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
      return {};
    }
  }

  Future<ResponsePix> gerarQrCode(String valor, String nome) async {
    final valorFormatado = formatarValor(valor);
    num valorFinal = num.tryParse(valorFormatado) ?? 0.0;
    RequestPix request = RequestPix(
      descricao: nome,
      valor: valorFinal,
      email: 'primeropiolin@gmail.com',
      cnpj: '80233616942',
      name: 'Jorge Prado',
    );
    final response = await gerarPix(request);
    return response;
  }

  String formatarValor(String valor) {
    return valor.replaceAll(",", "."); // troca vírgula por ponto
  }

  Future<ResponsePix> gerarPix(RequestPix body) async {
    try {
      emit(PaymentLoading());

      final result = await _paymentRepository.gerarPix(body);

      emit(PaymentLoaded());
      return result;
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
      return ResponsePix();
    }
  }

  Future<Map<String, dynamic>> buscaNrPedido() async {
    try {
      emit(PaymentLoading());

      final response = await _paymentRepository.buscaNrPedido();

      emit(PaymentLoaded());
      return response;
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
      return {};
    }
  }
}
