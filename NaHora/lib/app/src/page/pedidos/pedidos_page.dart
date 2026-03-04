import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/src/page/pedidos/acompanhar_pedido_page.dart';
import 'package:nahora/app/src/page/pedidos/models/pedidos_model.dart';
import 'package:nahora/app/src/page/pedidos/pedidos_controller.dart';
import 'package:nahora/app/src/page/pedidos/pedidos_state.dart';
import 'package:nahora/app/src/widgets/custom_card_item.dart';
import 'package:provider/provider.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends BaseState<PedidosPage, PedidosController> {
  String _value = "todos";
  bool favorite = false;
  List<PedidosModel>? pedidosModel = [];

  @override
  void onReady() async {
    super.onReady();
    await controller.listarPedidos();
    setState(() {
      pedidosModel = controller.state.pedidos;
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PedidosController, PedidosState>(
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
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            centerTitle: true,
            title: CupertinoSlidingSegmentedControl<String>(
              groupValue: _value,
              proportionalWidth: true,
              thumbColor: ColorsConstants.focusColor,

              children: {
                "todos": Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Todos",
                    style: TextStyle(color: ColorsConstants.primaryColor),
                  ),
                ),
                "andamento": Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Em andamento",
                    style: TextStyle(color: ColorsConstants.primaryColor),
                  ),
                ),
                "finalizados": Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16),
                  child: Text(
                    "Finalizados",
                    style: TextStyle(color: ColorsConstants.primaryColor),
                  ),
                ),
              },
              onValueChanged: (value) {
                if (value != null) {
                  setState(() {
                    _value = value;
                    filtrarPedidos();
                  });
                }
              },
            ),
          ),
          body: RefreshIndicator(
            onRefresh: () async {
              await controller.listarPedidos();
              setState(() {
                pedidosModel = controller.state.pedidos;
              });
            },
            child: Center(
              child: ListView.builder(
                itemCount: pedidosModel?.length,
                itemBuilder: (context, index) {
                  PedidosModel pedido = pedidosModel![index];
                  return CustomCardItem(
                    favorite: favorite,
                    onPressedFavorito: () {
                      setState(() {
                        favorite = !favorite;
                      });
                      log(pedido.tempoEstimado.toString());
                    },
                    nomeProduto: pedido.produtoNome,
                    preco: "R\$ ${pedido.produtoPreco}",
                    numeroPedido: numeroMascarado(pedido.pedidoNumero),
                    tempoEstimado: pedido.tempoEstimado ?? "25",
                    descricao:
                        "${pedido.quantidade}x ${pedido.produtosDescricao}",
                    status: pedido.pedidoStatus,
                    horaEntrega: DateFormat(
                      'HH:mm',
                    ).format(pedido.horaEntrega ?? DateTime.now()),
                    onPressedAcompanharPedido: () {
                      navegarAcompanharPedidoPage(pedido.pedidoId ?? 0);
                    },
                  );
                },
              ),
            ),
          ),
        );
      },
    );
  }

  void filtrarPedidos() {
    if (_value == "todos") {
      setState(() {
        pedidosModel = controller.state.pedidos;
      });
    } else if (_value == "andamento") {
      setState(() {
        pedidosModel = controller.state.pedidos
            ?.where(
              (pedido) =>
                  pedido.pedidoStatus == "Caminho" ||
                  pedido.pedidoStatus == "Preparo" ||
                  pedido.pedidoStatus == "Pendente",
            )
            .toList();
        log(pedidosModel!.length.toString());
      });
    } else if (_value == "finalizados") {
      setState(() {
        pedidosModel = controller.state.pedidos
            ?.where(
              (pedido) =>
                  pedido.pedidoStatus == "Finalizado" ||
                  pedido.pedidoStatus == "Cancelado",
            )
            .toList();
      });
    }
  }

  String numeroMascarado(int? pedidoNumero) {
    final numeroStr = pedidoNumero.toString();

    if (numeroStr.length <= 4) return numeroStr;

    final primeiros = numeroStr.substring(0, 4);
    final restoMascarado = '*' * (numeroStr.length - 4);

    return '$primeiros$restoMascarado';
  }

  void navegarAcompanharPedidoPage(int pedidoId) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) => Provider.value(
          value: Provider.of<PedidosController>(context, listen: false),
          child: AcompanharPedidoPage(pedidoId: pedidoId),
        ),
      ),
    );
  }
}
