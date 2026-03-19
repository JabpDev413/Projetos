// ignore_for_file: deprecated_member_use

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/client/models/usuario_model.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_controller.dart';
import 'package:nahora/app/src/entregador/pages/home/entregador_state.dart';
import 'package:nahora/app/src/entregador/pages/home/models/entregador_pedido_response.dart';
import 'package:nahora/app/src/entregador/pages/home/widgets/entregador_card_pedidos.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:provider/provider.dart';

class EntregadorHomePage extends StatefulWidget {
  const EntregadorHomePage({super.key});

  @override
  State<EntregadorHomePage> createState() => _EntregadorHomePageState();
}

class _EntregadorHomePageState
    extends BaseState<EntregadorHomePage, EntregadorController> {
  String _value = "disponiveis";

  List<EntregadorPedidoResponse> pedidos = [];
  UsuarioModel usuarioModel = UsuarioModel();

  @override
  void onReady() async {
    super.onReady();
    await controller.listarPedidos();
    setState(() {
      pedidos = controller.state.pedidos!
          .where((p) => p.status == "Pronto")
          .toList();
      usuarioModel = Provider.of<AuthProvider>(
        context,
        listen: false,
      ).usuarioModel;
    });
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
          return RefreshIndicator(
            onRefresh: () async {
              await controller.listarPedidos();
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
                              "Disponíveis (${state.pedidos!.where((p) => p.status == "Pronto").length.toString()})",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                          "emrota": Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Em rota (${state.pedidos!.where((p) => p.status == "Caminho").length.toString()})",
                              style: TextStyle(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                          "entregues": Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16),
                            child: Text(
                              "Entregues (${state.pedidos!.length.toString()})",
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
                            if (_value == "emrota") {
                              setState(() {
                                pedidos = controller.state.pedidos!
                                    .where((p) => p.status == "Caminho")
                                    .toList();
                              });
                            } else if (_value == "disponiveis") {
                              setState(() {
                                pedidos = controller.state.pedidos!
                                    .where((p) => p.status == "Pronto")
                                    .toList();
                              });
                            } else {
                              setState(() {
                                pedidos = controller.state.pedidos ?? [];
                              });
                            }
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
                              CircleAvatar(child: Icon(Icons.person)),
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
                                  Container(
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: ColorsConstants.appBarVeganColor
                                          .withOpacity(0.2),
                                    ),
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Row(
                                        children: [
                                          FaIcon(
                                            FontAwesomeIcons.solidCircle,
                                            size: 10,
                                            color: ColorsConstants
                                                .appBarVeganColor,
                                          ),
                                          const SizedBox(width: 5),
                                          Text(
                                            "Online",
                                            style: context
                                                .cusotomFontes
                                                .textBold
                                                .copyWith(
                                                  color: ColorsConstants
                                                      .appBarVeganColor,
                                                ),
                                          ),
                                        ],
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
                                      onPressed: () {},
                                      icon: FaIcon(
                                        FontAwesomeIcons.signOutAlt,
                                        size: 15,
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
                                        state.pedidos!
                                            .where((p) => p.status == "Pronto")
                                            .length
                                            .toString(),
                                      ),
                                      Text("Disponiveis"),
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
                                        state.pedidos!
                                            .where((p) => p.status == "Caminho")
                                            .length
                                            .toString(),
                                      ),
                                      Text("Em andamento"),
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
                                      Text(state.pedidos!.length.toString()),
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
                    EntregadorPedidoResponse pedido = pedidos[index];
                    return Padding(
                      padding: const EdgeInsets.only(
                        top: 15.0,
                        left: 15,
                        right: 15,
                      ),
                      child: EntregadorCardPedidos(pedido: pedido),
                    );
                  }, childCount: pedidos.length),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
