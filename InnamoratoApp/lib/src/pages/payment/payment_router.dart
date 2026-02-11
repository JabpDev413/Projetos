import 'package:flutter/material.dart';
import 'package:innamoratoapp/src/pages/payment/payment_controller.dart';
import 'package:innamoratoapp/src/pages/payment/payment_page.dart';
import 'package:innamoratoapp/src/pages/payment/payment_repository.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';
import 'package:provider/provider.dart';

class PaymentRouter {
  PaymentRouter._();
  static Widget page() => MultiProvider(
    providers: [
      Provider<PaymentRepository>(
        create: (context) => PaymentRepository(restClient: context.read()),
      ),
      Provider<PaymentController>(
        create: (context) => PaymentController(
          context.read<PaymentRepository>(),
          context.read<WebSocketProvider>(),
        ),
      ),
    ],
    child: const PaymentPage(),
  );
}
