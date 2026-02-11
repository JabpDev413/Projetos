import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamoratoapp/core/ui/base/base_state.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/fontes_letras.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_controller.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_state.dart';
import 'package:innamoratoapp/src/providers/auth_provider.dart';
import 'package:innamoratoapp/src/providers/web_socket_provider.dart';
import 'package:provider/provider.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends BaseState<PedidosPage, PedidosController> {
  List<Map<String, dynamic>> pedidos = [];
  late WebSocketProvider ws;
  String mesa = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      setState(() {
        mesa = Provider.of<AuthProvider>(context, listen: false).mesa;
      });
      ws = Provider.of<WebSocketProvider>(context, listen: false);
      ws.addListener(_ouvirNotificacao);
      final response = await controller.buscaNrPedido(mesa);

      setState(() {
        pedidos = response;
      });
    });
  }

  void _ouvirNotificacao() async {
    if (!mounted) return;
    if (ws.notificacaoNova) {
      final response = await controller.buscaNrPedido(mesa);
      setState(() {
        pedidos = response;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    context.watch<WebSocketProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      body: BlocConsumer<PedidosController, PedidosState>(
        listener: (context, state) async {
          switch (state) {
            case PedidosLoading():
              showLoader();
              break;

            case PedidosLoaded():
              hideLoader();
              break;

            case PedidosFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case PedidosSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case PedidosInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Center(
            child: SizedBox(
              width: context.percentWidth(0.9),
              child: Column(
                children: [
                  const SizedBox(height: 24),
                  Expanded(
                    child: ListView.builder(
                      itemCount: pedidos.length,
                      itemBuilder: (context, index) {
                        Map<String, dynamic> pedido = pedidos[index];
                        List<Map<String, dynamic>> itens =
                            List<Map<String, dynamic>>.from(pedido['itens']);

                        final numero = pedido['nrPedido'].toString();
                        final ultimos4 = numero.length > 4
                            ? numero.substring(numero.length - 4)
                            : numero;

                        final inicio = numero.length > 4
                            ? numero.substring(0, numero.length - 4)
                            : '';

                        return SizedBox(
                          width: context.percentWidth(0.6),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text.rich(
                                    TextSpan(
                                      children: [
                                        TextSpan(
                                          text: inicio,
                                          style: context.cusotomFontes.black
                                              .copyWith(
                                                color:
                                                    ColorsConstants.azulColor,
                                                fontSize: 16,
                                              ),
                                        ),
                                        TextSpan(
                                          text: ultimos4,
                                          style: context.cusotomFontes.black
                                              .copyWith(
                                                color:
                                                    ColorsConstants.letrasColor,
                                                fontSize: 20, // ← maior
                                                letterSpacing: 1.5,
                                              ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    itens
                                        .map(
                                          (i) =>
                                              "${i['quantidade']}x ${i['nomeProduto']}",
                                        )
                                        .join(', '),
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color:
                                              ServiceColors.reformaConstrucao,
                                          fontSize: 14,
                                        ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "Tempo de preparo",
                                    style: context.cusotomFontes.bold.copyWith(
                                      color: ColorsConstants.secundaryColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
