import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/widget_pedido_seller_android.dart';
import 'package:ecommerce/src/pages/seller/pedidosSeller/widgets/widget_pedido_seller_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class PedidosSellerPage extends StatefulWidget {
  const PedidosSellerPage({super.key});

  @override
  State<PedidosSellerPage> createState() => _PedidosSellerPageState();
}

class _PedidosSellerPageState extends State<PedidosSellerPage> {
  int selectedFiltro = 1;
  @override
  Widget build(BuildContext context) {
    return _buildPlatformLoading();
  }

  Widget _buildPlatformLoading() {
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return SingleChildScrollView(
        child: WidgetPedidoSellerWeb(
          onTapTodos: () => onTapFiltro(1),
          onTapPendentes: () => onTapFiltro(2),
          onTapEnviados: () => onTapFiltro(3),
          onTapEntregues: () => onTapFiltro(4),
          onTapCancelado: () => onTapFiltro(5),
          selectedFiltro: selectedFiltro,
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetPedidoSellerAndroid(
        onTapTodos: () => onTapFiltro(1),
        onTapPendentes: () => onTapFiltro(2),
        onTapEnviados: () => onTapFiltro(3),
        onTapEntregues: () => onTapFiltro(4),
        onTapCancelado: () => onTapFiltro(5),
        selectedFiltro: selectedFiltro,
      ),
    );
  }

  void onTapFiltro(int filtro) {
    setState(() {
      selectedFiltro = filtro;
    });
  }
}
