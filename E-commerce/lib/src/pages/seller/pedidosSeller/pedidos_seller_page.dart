import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/response/seller_pedidos_response.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/pedidos_seller_state.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/widget_pedido_seller_android.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/widget_pedido_seller_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PedidosSellerPage extends StatefulWidget {
  const PedidosSellerPage({super.key});

  @override
  State<PedidosSellerPage> createState() => _PedidosSellerPageState();
}

class _PedidosSellerPageState
    extends BaseState<PedidosSellerPage, PedidosSellerController> {
  int selectedFiltro = 1;
  List<SellerPedidosResponse> pedidosList = [];

  @override
  void onReady() async {
    super.onReady();
    await controller.findOrdersSeller();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PedidosSellerController, PedidosSellerState>(
      listener: (context, state) {
        switch (state.status) {
          case PedidosSellerStatus.loading:
            showLoader();
            break;
          case PedidosSellerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case PedidosSellerStatus.success:
            hideLoader();
            break;
          case PedidosSellerStatus.loaded:
            pedidosList = state.pedidosList;
            hideLoader();
            break;
          default:
            hideLoader();
        }
      },
      builder: (context, state) {
        return _buildPlatformLoading();
      },
    );
  }

  Widget _buildPlatformLoading() {
    final width = MediaQuery.of(context).size.width;
    // 1. Verificação PRIORITÁRIA: WEB
    if (width < 850) {
      return SingleChildScrollView(
        child: WidgetPedidoSellerAndroid(
          onTapTodos: () => onTapFiltro(1),
          onTapPendentes: () => onTapFiltro(2),
          onTapEnviados: () => onTapFiltro(3),
          onTapEntregues: () => onTapFiltro(4),
          onTapCancelado: () => onTapFiltro(5),
          selectedFiltro: selectedFiltro,
          pedidosList: pedidosList,
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetPedidoSellerWeb(
        onTapTodos: () => onTapFiltro(1),
        onTapPendentes: () => onTapFiltro(2),
        onTapEnviados: () => onTapFiltro(3),
        onTapEntregues: () => onTapFiltro(4),
        onTapCancelado: () => onTapFiltro(5),
        selectedFiltro: selectedFiltro,
        pedidosList: pedidosList,
      ),
    );
  }

  void onTapFiltro(int filtro) {
    if (filtro == 1) {}
    switch (filtro) {
      case 1:
        setState(() {
          pedidosList = controller.state.pedidosList;
          selectedFiltro = filtro;
        });
        break;
      case 2:
        setState(() {
          selectedFiltro = filtro;
          pedidosList = controller.state.pedidosList
              .where((ordem) => ordem.status == "PENDENTE")
              .toList();
        });
        break;
      case 3:
        setState(() {
          selectedFiltro = filtro;
          pedidosList = controller.state.pedidosList
              .where((ordem) => ordem.status == "ENVIADO")
              .toList();
        });
        break;
      case 4:
        setState(() {
          selectedFiltro = filtro;
          pedidosList = controller.state.pedidosList
              .where((ordem) => ordem.status == "COMPLETADO")
              .toList();
        });
        break;
      case 5:
        setState(() {
          selectedFiltro = filtro;
          pedidosList = controller.state.pedidosList
              .where((ordem) => ordem.status == "CANCELADO")
              .toList();
        });
        break;
    }
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }
}
