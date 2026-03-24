// ignore_for_file: use_build_context_synchronously, deprecated_member_use

import 'dart:async';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_controller.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_state.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';
import 'package:nahora/app/src/entregador/pages/home/models/relatorios_totais_pedidos_entregador.dart';
import 'package:nahora/app/src/entregador/pages/home/widgets/entregador_card_pedidos.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:provider/provider.dart';

class EntregadorHomePage extends StatefulWidget {
  const EntregadorHomePage({super.key});

  @override
  State<EntregadorHomePage> createState() => _EntregadorHomePageState();
}

class _EntregadorHomePageState
    extends BaseState<EntregadorHomePage, EntregadorController> {
  String _value = "disponiveis";

  UsuarioModel usuarioModel = UsuarioModel();

  late StreamSubscription _subscription;

  @override
  void onReady() async {
    super.onReady();

    final socketProvider = Provider.of<WebSocketProvider>(
      context,
      listen: false,
    );
    socketProvider.conectar();

    await controller.pedidosAceitos();
    await controller.pedidosEmROta();
    await controller.pedidosTotais();

    _subscription = socketProvider.atualizarDashboardStream.listen((_) async {
      socketProvider.pedidoIde != [] && socketProvider.pedidoIde.isNotEmpty
          ? await controller.listarPedidos(socketProvider.pedidoIde)
          : controller.setPedidos();
    });

    setState(() {
      // pedidos = controller.state.pedidos!
      //     .where((p) => p.status == "Pronto")
      //     .toList();
      usuarioModel = Provider.of<AuthProvider>(
        context,
        listen: false,
      ).usuarioModel;
    });
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(title: const Text('home entregador')),
      body: BlocConsumer<EntregadorController, EntregadorState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            success: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          List<List<EntregadorPedidoResponse>> agruparPedidos(
            List<EntregadorPedidoResponse> pedidos,
            int tamanho,
          ) {
            List<List<EntregadorPedidoResponse>> grupos = [];
            for (var i = 0; i < state.pedidos!.length; i += tamanho) {
              grupos.add(
                state.pedidos!.sublist(
                  i,
                  i + tamanho > state.pedidos!.length
                      ? state.pedidos!.length
                      : i + tamanho,
                ),
              );
            }
            return grupos;
          }

          List<List<EntregadorPedidoResponse>> grupoDePedidos = [];

          if (_value == "emrota") {
            grupoDePedidos.add(state.pedidosEmRota!);
          } else if (_value == "aceitos") {
            grupoDePedidos.add(state.pedidosAceitos!);
          } else {
            grupoDePedidos = agruparPedidos(
              state.pedidos ?? [],
              state.pedidos!.length,
            );
          }

          log(state.pedidosEmRota.toString());

          return RefreshIndicator(
            onRefresh: () async {
              // await controller.listarPedidos(socketProvider.pedidoIde);
            },
            child: CustomScrollView(
              slivers: [
                SliverAppBar(
                  backgroundColor: ColorsConstants.letrasColor,
                  expandedHeight: 200.0,
                  floating: false,
                  pinned: true, // Mantém uma barra pequena quando encolhe
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(50),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 15.0,
                        left: 15,
                        right: 15,
                      ),
                      child: CupertinoSlidingSegmentedControl<String>(
                        groupValue: _value,
                        proportionalWidth: true,

                        thumbColor: ColorsConstants.laranja,

                        children: {
                          "disponiveis": Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Disponíveis",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                          "aceitos": Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Aceitos",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                          "emrota": Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Em rota",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                        },
                        onValueChanged: (value) async {
                          if (value != null) {
                            setState(() {
                              _value = value;
                            });
                          }
                        },
                      ),
                    ),
                  ),
                  flexibleSpace: FlexibleSpaceBar(
                    centerTitle: true,
                    background: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Column(
                        children: [
                          const SizedBox(height: 50),
                          Row(
                            children: [
                              CircleAvatar(
                                backgroundColor: ColorsConstants.laranja
                                    .withOpacity(0.2),
                                child: Icon(
                                  Icons.person_2_outlined,
                                  color: ColorsConstants.laranja,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text("Olá,"),
                                      SizedBox(
                                        width: context.percentWidth(0.25),
                                        child: Text(
                                          usuarioModel.nome ?? "",
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(width: context.percentWidth(0.25)),
                                  InkWell(
                                    onTap: () {
                                      if (Provider.of<WebSocketProvider>(
                                        context,
                                        listen: false,
                                      ).entregadorOnline) {
                                        Provider.of<WebSocketProvider>(
                                          context,
                                          listen: false,
                                        ).alternarStatusOnline(false);
                                      } else {
                                        Provider.of<WebSocketProvider>(
                                          context,
                                          listen: false,
                                        ).alternarStatusOnline(true);
                                      }
                                      setState(() {});
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color:
                                            Provider.of<WebSocketProvider>(
                                              context,
                                              listen: false,
                                            ).entregadorOnline
                                            ? ColorsConstants.appBarVeganColor
                                                  .withOpacity(0.2)
                                            : ColorsConstants.black.withOpacity(
                                                0.2,
                                              ),
                                      ),
                                      child: Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Row(
                                          children: [
                                            FaIcon(
                                              FontAwesomeIcons.solidCircle,
                                              size: 10,
                                              color:
                                                  Provider.of<
                                                        WebSocketProvider
                                                      >(context, listen: false)
                                                      .entregadorOnline
                                                  ? ColorsConstants
                                                        .appBarVeganColor
                                                  : ColorsConstants.focusColor,
                                            ),
                                            const SizedBox(width: 5),
                                            Text(
                                              Provider.of<WebSocketProvider>(
                                                    context,
                                                    listen: false,
                                                  ).entregadorOnline
                                                  ? "Online"
                                                  : "Offline",
                                              style: context
                                                  .cusotomFontes
                                                  .textBold
                                                  .copyWith(
                                                    color:
                                                        Provider.of<
                                                              WebSocketProvider
                                                            >(
                                                              context,
                                                              listen: false,
                                                            )
                                                            .entregadorOnline
                                                        ? ColorsConstants
                                                              .appBarVeganColor
                                                        : ColorsConstants
                                                              .focusColor,
                                                  ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 5),
                                  Container(
                                    width: 40,
                                    height: 40,
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: ColorsConstants.black.withOpacity(
                                        0.5,
                                      ),
                                    ),
                                    child: IconButton(
                                      onPressed: () async {
                                        await Provider.of<AuthProvider>(
                                          context,
                                          listen: false,
                                        ).logout();
                                        Navigator.of(
                                          context,
                                        ).pushNamedAndRemoveUntil(
                                          Rotas.login,
                                          (route) => false,
                                        );
                                      },
                                      icon: FaIcon(
                                        FontAwesomeIcons.signOutAlt,
                                        size: 15,
                                        color: ColorsConstants.primaryColor
                                            .withOpacity(0.4),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                width: 125,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: ColorsConstants.black.withOpacity(0.5),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        state.totais!.totalAceitos.toString(),
                                      ),
                                      Text("Aceitos"),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: 125,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: ColorsConstants.black.withOpacity(0.5),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        state.totais!.totalRecusados.toString(),
                                        style: TextStyle(
                                          color:
                                              state.totais!.totalRecusados != 0
                                              ? ColorsConstants.appBarMeatColor
                                              : ColorsConstants.primaryColor,
                                        ),
                                      ),
                                      Text("Recusados"),
                                    ],
                                  ),
                                ),
                              ),
                              Container(
                                width: 125,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: ColorsConstants.black.withOpacity(0.5),
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Column(
                                    children: [
                                      Text(
                                        "${state.totais!.totalEntregados ?? 0}",
                                        style: TextStyle(
                                          color:
                                              state.totais!.totalEntregados != 0
                                              ? ColorsConstants.appBarVeganColor
                                              : ColorsConstants.primaryColor,
                                        ),
                                      ),
                                      Text("Entregues"),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // Aqui entraria sua lista de categorias e produtos
                SliverList(
                  delegate: SliverChildBuilderDelegate((context, index) {
                    // EntregadorPedidoResponse pedido = _value == "disponiveis"
                    //     ? (grupoDePedidos)[index]
                    //     : pedidos[index];

                    // if (index >= grupoDePedidos.length)
                    //   return const SizedBox.shrink();

                    final subLista = grupoDePedidos[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        top: 15.0,
                        left: 15,
                        right: 15,
                      ),
                      child: EntregadorCardPedidos(
                        pedido: subLista,
                        labelBotao: _value == "disponiveis"
                            ? "Aceitar entrega"
                            : "Começar rota",
                        onPressed:
                            (List<EntregadorPedidoResponse> idspedidos) async {
                              List<int> idsPedidos = idspedidos
                                  .map((p) => p.id ?? 0)
                                  .toList();
                              final response = await controller.aceitarEntrega(
                                idsPedidos,
                              );
                              await controller.pedidosAceitos();
                              await controller.pedidosEmROta();
                              await controller.pedidosTotais();
                              if (response == true) {
                                controller.setPedidos();
                                await controller.pedidosAceitos();
                                await controller.pedidosEmROta();
                                await controller.pedidosTotais();
                              } else {
                                showInfo("Não foi possível aceitar o pedido.");
                                return;
                              }
                            },
                        onPressedCancelar:
                            (List<EntregadorPedidoResponse> idspedidos) async {
                              controller.setPedidos();
                              await controller.pedidosAceitos();
                              await controller.pedidosEmROta();
                              await controller.pedidosTotais();
                            },

                        styleButton: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            ColorsConstants.laranja,
                          ),
                        ),
                        disponivel: _value == "disponiveis" ? true : false,
                        styleButtonCancelar: ButtonStyle(
                          backgroundColor: WidgetStateProperty.all(
                            ColorsConstants.appBarMeatColor.withOpacity(0.4),
                          ),
                        ),
                      ),
                    );
                  }, childCount: (grupoDePedidos).length),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
