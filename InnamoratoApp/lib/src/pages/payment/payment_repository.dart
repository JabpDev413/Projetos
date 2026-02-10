import 'package:dio/dio.dart';
import 'package:innamoratoapp/core/exceptions/create_exception.dart';
import 'package:innamoratoapp/core/exceptions/repository_exception.dart';
import 'package:innamoratoapp/core/rest_client/rest_client.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_pix.dart';
import 'package:innamoratoapp/src/pages/payment/models/response_pix.dart';

class PaymentRepository {
  final RestClient restClient;
  PaymentRepository({required this.restClient});

  Future<Map<String, dynamic>> buscarStatusPix(int paymentId) async {
    try {
      final response = await restClient.unauth.get(
        '/payment/pix-status',
        queryParameters: {'paymentId': paymentId},
      );
      return response.data;
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<ResponsePix> gerarPix(RequestPix body) async {
    try {
      final response = await restClient.unauth.post(
        "/payment/buscar/copi-cola",
        data: body.toJson(),
      );
      return ResponsePix.fromMap(response.data);
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }

  Future<Map<String, dynamic>> buscaNrPedido() async {
    try {
      final response = await restClient.auth.get('/cliente/buscar/nrPedido');
      return response.data;
    } on DioException catch (e) {
      e.response?.statusCode == 401
          ? {throw RepositoryException(message: "Problemas de conexão")}
          : throw CreateException.dioException(e);
    }
  }
}
