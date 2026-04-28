// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:ecommerce/core/exceptions/create_exception.dart';
import 'package:ecommerce/core/rest_client/rest_client.dart';
import 'package:ecommerce/src/models/payment_method_model.dart';

class PaymentSellerRepository {
  final RestClient restClient;
  PaymentSellerRepository({required this.restClient});

  Future<List<PaymentMethodModel>> findPaymentMethod() async {
    try {
      final response = await restClient.auth.dio.get(
        '/app/findAllPaymentMethod',
      );
      return response.data
          .map<PaymentMethodModel>((c) => PaymentMethodModel.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }

  Future<List<PaymentMethodModel>> ativePaymentMethod(
    int id,
    bool ative,
  ) async {
    try {
      final response = await restClient.auth.dio.get(
        '/seller/ativePaymentMethod',
        queryParameters: {"id": id, "ative": ative},
      );
      return response.data
          .map<PaymentMethodModel>((c) => PaymentMethodModel.fromMap(c))
          .toList();
    } catch (e) {
      throw CreateException.dioException(e);
    }
  }
}
