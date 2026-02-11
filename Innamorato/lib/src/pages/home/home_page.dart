import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:innamorato/core/router/rotas.dart';
import 'package:innamorato/core/ui/base/base_state.dart';

import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';
import 'package:innamorato/src/pages/home/home_controller.dart';
import 'package:innamorato/src/pages/home/home_state.dart';
import 'package:innamorato/src/providers/web_socket_provider.dart';
import 'package:provider/provider.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends BaseState<HomePage, HomeController> {
  List<Map<String, dynamic>> pedidos = [];
  bool notificacao = false;
  late WebSocketProvider ws;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      ws = Provider.of<WebSocketProvider>(context, listen: false);
      ws.conectar();
      ws.addListener(_ouvirNotificacao);
      ws.notificacaoFalse = false;
      final response = await controller.buscarPedidos();
      setState(() {
        pedidos = response;
      });
    });
  }

  void _ouvirNotificacao() async {
    if (!mounted) return;
    if (ws.notificacaoNova) {
      final response = await controller.buscarPedidos();
      setState(() {
        pedidos = response;
      });
    }
  }

  @override
  void dispose() {
    ws.removeListener(_ouvirNotificacao);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    context.watch<WebSocketProvider>();

    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      drawer: Drawer(
        backgroundColor: ColorsConstants.primaryColor,
        child: Stack(
          children: [
            ListView(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.menu_book_outlined,
                    color: ServiceColors.servicosDomesticos,
                  ),
                  title: Text(
                    "Cardapios",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    Navigator.of(context).pushNamed(Rotas.cardapio);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.table_chart_outlined,
                    color: ServiceColors.reparosManutencao,
                  ),
                  title: Text(
                    "Modalidades",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    Navigator.of(context).pushNamed(Rotas.modalidade);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.apple_rounded,
                    color: ServiceColors.tecnologia,
                  ),
                  title: Text(
                    "Produtos",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    Navigator.of(context).pushNamed(Rotas.produto);
                  },
                ),
              ],
            ),
          ],
        ),
      ),

      body: BlocConsumer<HomeController, HomeState>(
        listener: (context, state) async {
          switch (state) {
            case HomeLoading():
              showLoader();
              break;

            case HomeLoaded():
              hideLoader();
              break;

            case HomeFailure(:final errorMessage):
              hideLoader();
              showError(
                errorMessage!.isNotEmpty
                    ? errorMessage
                    : 'Login ou senha inválidos',
              );
              break;

            case HomeSuccess():
              hideLoader();
              showSuccess('Cadastro realizado com sucesso');

              break;

            case HomeInitial():
              hideLoader();
              break;
          }
        },
        builder: (context, state) {
          return Center(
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
                      return Center(
                        child: SizedBox(
                          width: context.percentWidth(0.6),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text.rich(
                                        TextSpan(
                                          children: [
                                            TextSpan(
                                              text: inicio,
                                              style: context.cusotomFontes.black
                                                  .copyWith(
                                                    color: ColorsConstants
                                                        .azulColor,
                                                    fontSize: 16,
                                                  ),
                                            ),
                                            TextSpan(
                                              text: ultimos4,
                                              style: context.cusotomFontes.black
                                                  .copyWith(
                                                    color: ColorsConstants
                                                        .letrasColor, // ← cor diferente
                                                    fontSize: 20, // ← maior
                                                    letterSpacing: 1.5,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      Text(
                                        itens
                                            .map(
                                              (i) =>
                                                  "${i['quantidade']}x ${i['nomeProduto']}",
                                            )
                                            .join('\n'),
                                        style: context.cusotomFontes.medium
                                            .copyWith(
                                              color: ServiceColors
                                                  .reformaConstrucao,
                                              fontSize: 14,
                                            ),
                                      ),
                                      Text(
                                        pedido['mesa'],
                                        style: context.cusotomFontes.medium
                                            .copyWith(
                                              color:
                                                  ColorsConstants.letrasColor,
                                              fontSize: 14,
                                            ),
                                      ),
                                      Text(
                                        'R\$ ${pedido['vlTotal']}',
                                        style: context.cusotomFontes.medium
                                            .copyWith(
                                              color: ServiceColors.seguranca,
                                              fontSize: 14,
                                            ),
                                      ),
                                    ],
                                  ),
                                  Column(
                                    children: [
                                      TextButton(
                                        onPressed: () async {
                                          final response = await controller
                                              .entregarPedido(
                                                pedido['nrPedido'],
                                                pedido['mesa'],
                                              );
                                          if (response) {
                                            ws.sendNotificacao(pedido['mesa']);
                                            final response = await controller
                                                .buscarPedidos();
                                            setState(() {
                                              pedidos = response;
                                            });
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            Column(
                                              children: [
                                                Text(
                                                  'Pronto',
                                                  style: context
                                                      .cusotomFontes
                                                      .bold
                                                      .copyWith(
                                                        color: ServiceColors
                                                            .mudancaTransporte,
                                                      ),
                                                ),
                                                Icon(
                                                  Icons.check_circle,
                                                  color: ServiceColors
                                                      .mudancaTransporte,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      TextButton(
                                        onPressed: () async {
                                          final response = await controller
                                              .cancelarPedido(
                                                pedido['nrPedido'],
                                                pedido['mesa'],
                                              );
                                          if (response) {
                                            ws.sendNotificacao(pedido['mesa']);
                                            final response = await controller
                                                .buscarPedidos();
                                            setState(() {
                                              pedidos = response;
                                            });
                                          }
                                        },
                                        child: Row(
                                          children: [
                                            Column(
                                              children: [
                                                Text(
                                                  'Cancelado',
                                                  style: context
                                                      .cusotomFontes
                                                      .bold
                                                      .copyWith(
                                                        color: ServiceColors
                                                            .seguranca,
                                                      ),
                                                ),
                                                Icon(
                                                  Icons.cancel,
                                                  color:
                                                      ServiceColors.seguranca,
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
