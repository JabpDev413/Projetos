import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:servicespro/core/router/rotas.dart';
import 'package:servicespro/core/ui/base/base_state.dart';
import 'package:servicespro/core/ui/style/size_extension.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_controller.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/client_pedidos_state.dart';
import 'package:servicespro/src/pages/client_pages/client_pedidos/models/client_pedidos_response.dart';
import 'package:servicespro/src/widgets/client/client_pedido/card_pedidos.dart';
import 'package:servicespro/src/widgets/client/client_pedido/filtros_pedido.dart';

class ClientPedidosScreen extends StatefulWidget {
  const ClientPedidosScreen({super.key});

  @override
  State<ClientPedidosScreen> createState() => _ClientPedidosScreenState();
}

class _ClientPedidosScreenState
    extends BaseState<ClientPedidosScreen, ClientPedidosController> {
  int isSelec = 1;
  String status = "Pendente";

  List<ClientPedidosResponse> pedidosAbertos = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      buscarPedidos();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return BlocConsumer<ClientPedidosController, ClientPedidosState>(
      listener: (context, state) async {
        switch (state) {
          case ClientPedidosStateLoading():
            showLoader();
            break;
          case ClientPedidosStateLoaded():
            hideLoader();
            break;

          case ClientPedidosStateFailure(:final errorMessage):
            hideLoader();
            showError(
              errorMessage!.isNotEmpty ? errorMessage : 'Problemas de conexão',
            );
            break;

          case ClientPedidosStateSuccess():
            hideLoader();
            showSuccess('Sucesso');
            break;

          case ClientPedidosStateInitial():
            hideLoader();
            break;
        }
      },
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(
            child: Column(
              children: [
                FiltrosPedido(
                  onPressedAbertos: () async {
                    isSelected(1);
                    buscarPedidos();
                  },
                  onPressedEmAndamento: () async {
                    isSelected(2);
                    buscarPedidos();
                  },
                  onPressedFinalizados: () async {
                    isSelected(3);
                    buscarPedidos();
                  },
                  isSelec: isSelec,
                ),
                const SizedBox(height: 24),
                SizedBox(
                  width: context.percentWidth(1),
                  height: context.percentHeight(0.65),
                  child: ListView.builder(
                    itemCount: pedidosAbertos.length,
                    itemBuilder: (context, index) {
                      ClientPedidosResponse pedido = pedidosAbertos[index];
                      return CardPedidos(
                        isDark: isDark,
                        pedidosAbertosResponse: pedido,
                        onPressedAcompanhar: () {},
                        onPressedCancelar: () async {
                          await controller.cancelarPedidoServico(
                            pedido.idPedido ?? 0,
                          );
                          buscarPedidos();
                        },
                        onPressedAcompanharProgresso: () {
                          Navigator.of(context).pushNamed(
                            Rotas.clientHistoricoServico,
                            arguments: {"idPedido": pedido.idPedido},
                          );
                        },
                        onPressedVerDetalhes: () {},
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void isSelected(int value) {
    if (value == 1) {
      setState(() {
        status = "Pendente";
      });
    }
    if (value == 2) {
      setState(() {
        status = "Andamento";
      });
    }
    if (value == 3) {
      setState(() {
        status = "Finalizado";
      });
    }
    setState(() {
      isSelec = value;
    });
  }

  void buscarPedidos() async {
    final response = await controller.buscarPedidosCliente(status);
    setState(() {
      pedidosAbertos = response;
    });
  }
}
