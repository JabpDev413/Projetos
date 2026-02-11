import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_pix.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_produto_quantidade.dart';
import 'package:innamoratoapp/src/pages/payment/models/response_pix.dart';
import 'package:innamoratoapp/src/pages/payment/payment_repository.dart';
import 'package:innamoratoapp/src/pages/payment/payment_state.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';

class PaymentController extends Cubit<PaymentState> {
  final PaymentRepository _paymentRepository;
  final WebSocketProvider _webSocketProvider;

  PaymentController(this._paymentRepository, this._webSocketProvider)
    : super(PaymentInitial());

  Future<Map<String, dynamic>> buscarStatusPix(int paymentId) async {
    try {
      emit(PaymentLoading());

      final response = await _paymentRepository.buscarStatusPix(paymentId);
      if (response['status'] == 'approved') {
        emit(PaymentSuccess());
      } else {
        emit(PaymentLoaded());
      }

      return response;
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
      return {};
    }
  }

  Future<ResponsePix> gerarQrCode(
    String valor,
    String nome,
    List<RequestProdutoQuantidade> produtosQuantidade,
  ) async {
    final valorFormatado = formatarValor(valor);
    num valorFinal = num.tryParse(valorFormatado) ?? 0.0;
    RequestPix request = RequestPix(
      descricao: nome,
      valor: valorFinal,
      email: 'primeropiolin@gmail.com',
      cnpj: '80233616942',
      name: 'Jorge Prado',
      produtosQuantidade: produtosQuantidade,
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

  Future<bool> enviarNotificacao() async {
    try {
      emit(PaymentInitial());
      final response = await _webSocketProvider.sendNotificacao();
      emit(PaymentSuccess());
      return response;
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
      return false;
    }
  }

  Future<void> testandoNotificacao(RequestPix body) async {
    try {
      emit(PaymentLoading());

      await _paymentRepository.testandoNotificacao(body);

      emit(PaymentSuccess());
    } on RepositoryException catch (e) {
      emit(PaymentFailure(errorMessage: e.message));
    }
  }
}
