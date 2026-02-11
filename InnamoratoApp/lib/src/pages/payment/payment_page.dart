import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/router/rotas.dart';
import 'package:innamoratoapp/core/ui/base/base_state.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_produto_quantidade.dart';
import 'package:innamoratoapp/src/pages/payment/payment_controller.dart';
import 'package:innamoratoapp/src/pages/payment/payment_state.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';
import 'package:provider/provider.dart';

class PaymentPage extends StatefulWidget {
  const PaymentPage({super.key});

  @override
  State<PaymentPage> createState() => _PaymentPageState();
}

class _PaymentPageState extends BaseState<PaymentPage, PaymentController> {
  String total = "";
  List<RequestProdutoQuantidade> produtoQuantidade = [];
  String qrCodeBase64 = '';
  String copiaCola = '';
  late WebSocketProvider ws;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      ws = Provider.of<WebSocketProvider>(context, listen: false);
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        total = arguments['total'];
        produtoQuantidade = arguments['produtoQuantidade'];
      });
      final response = await controller.gerarQrCode(
        total,
        "Pedido",
        produtoQuantidade,
      );
      setState(() {
        qrCodeBase64 = response.qrCodeBase64 ?? "";
      });
      Future.delayed(const Duration(minutes: 1), () {
        verificarPagamento(response.paymentId ?? 0);
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: BlocConsumer<PaymentController, PaymentState>(
        listener: (context, state) async {
          switch (state) {
            case PaymentLoading():
              showLoader();
              break;

            case PaymentLoaded():
              hideLoader();
              break;

            case PaymentFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case PaymentSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');
              ws.sendNotificacao();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Rotas.pedidos, (route) => false);
              break;

            case PaymentInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // QR CODE
                Container(
                  padding: const EdgeInsets.all(16),
                  height: 200,
                  width: 200,
                  decoration: BoxDecoration(
                    color: ColorsConstants.primaryColor,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [
                      BoxShadow(
                        color: ColorsConstants.azulColor,
                        blurRadius: 8,
                        offset: Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Image.memory(
                    base64Decode(qrCodeBase64),
                    width: 220,
                    height: 220,
                    fit: BoxFit.cover,
                    color: ColorsConstants.primaryColor,
                    colorBlendMode: BlendMode.modulate,
                  ),
                ),

                // Padding(padding: const EdgeInsets.only(top: 8)),

                // // TÍTULO
                // const Text(
                //   "Código Pix (Copia e Cola)",
                //   style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                // ),

                // Padding(padding: const EdgeInsets.only(top: 8)),

                // // CAMPO DO CÓDIGO
                // Container(
                //   width: 500,
                //   padding: const EdgeInsets.all(12),
                //   margin: const EdgeInsets.symmetric(horizontal: 16),
                //   decoration: BoxDecoration(
                //     color: ColorsConstants.primaryColor,
                //     borderRadius: BorderRadius.circular(10),
                //     boxShadow: [
                //       BoxShadow(
                //         color: ColorsConstants.azulColor,
                //         blurRadius: 8,
                //         offset: Offset(0, 3),
                //       ),
                //     ],
                //   ),
                //   child: SelectableText(
                //     copiaCola,
                //     style: const TextStyle(fontSize: 14),
                //   ),
                // ),

                // Padding(padding: const EdgeInsets.only(top: 30)),

                // // BOTÃO COPIAR
                // ElevatedButton.icon(
                //   style: ElevatedButton.styleFrom(
                //     backgroundColor: ColorsConstants.azulColor,
                //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                //     shape: RoundedRectangleBorder(
                //       borderRadius: BorderRadius.circular(8),
                //     ),
                //   ),
                //   onPressed: () {
                //     Clipboard.setData(ClipboardData(text: copiaCola));
                //     ScaffoldMessenger.of(context).showSnackBar(
                //       const SnackBar(
                //         content: Text(
                //           "Código Pix copiado!",
                //           style: TextStyle(color: Colors.white),
                //         ),
                //         backgroundColor: Colors.green,
                //       ),
                //     );
                //   },
                //   icon: Icon(Icons.copy, color: ColorsConstants.primaryColor),
                //   label: Text(
                //     "Copiar código",
                //     style: TextStyle(color: ColorsConstants.primaryColor),
                //   ),
                // ),
                // Padding(padding: const EdgeInsets.only(top: 8)),
              ],
            ),
          );
        },
      ),
    );
  }

  void verificarPagamento(int idPedido) async {
    await controller.buscarStatusPix(idPedido);
  }
}
