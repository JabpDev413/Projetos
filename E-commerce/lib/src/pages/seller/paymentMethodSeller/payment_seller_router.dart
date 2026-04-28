import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_page.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_repository.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class PaymentSellerRouter {
  PaymentSellerRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PaymentSellerRepository>(
        create: (context) =>
            PaymentSellerRepository(restClient: context.read()),
      ),
      Provider<PaymentSellerController>(
        create: (context) =>
            PaymentSellerController(context.read<PaymentSellerRepository>()),
      ),
    ],
    child: const PaymentSellerPage(),
  );
}
