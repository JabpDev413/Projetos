import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/response/seller_dashboard_response.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/dashboard_seller_state.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/widget_dashboard_seller_android.dart';
import 'package:ecommerce/src/pages/seller/dashboardSeller/widgets/widget_dashboard_seller_web.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';

class DashboardSellerPage extends StatefulWidget {
  const DashboardSellerPage({super.key});

  @override
  State<DashboardSellerPage> createState() => _DashboardSellerPageState();
}

class _DashboardSellerPageState
    extends BaseState<DashboardSellerPage, DashboardSellerController> {
  SellerDashboardResponse sellerDashboardResponse = SellerDashboardResponse(
    totalVendas: 0.0,
    ordensAtivas: 0,
    stockCount: 0,
    avaliacao: 0.0,
    salesDataDto: [],
    recentOrderDto: [],
  );

  String filtroSelecionado = "Semanal";

  @override
  void onReady() async {
    sellerDashboardResponse = await controller.findStoreDashboard(7);
    super.onReady();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardSellerController, DashboardSellerState>(
      listener: (context, state) {
        switch (state.status) {
          case DashboardSellerStatus.loading:
            showLoader();
            break;
          case DashboardSellerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case DashboardSellerStatus.success:
            hideLoader();
            break;
          case DashboardSellerStatus.loaded:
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
        child: WidgetDashboardSellerAndroid(
          sellerDashboardResponse: sellerDashboardResponse,
          filtroSelecionado: filtroSelecionado,
          onChangedFiltro: onChangedFiltro,
          onPressedVerPedidos: onPressedVerPedidos,
        ),
      );
    }
    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetDashboardSellerWeb(
        sellerDashboardResponse: sellerDashboardResponse,
        filtroSelecionado: filtroSelecionado,
        onChangedFiltro: onChangedFiltro,
        onPressedVerPedidos: onPressedVerPedidos,
      ),
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  void onChangedFiltro(String? value) async {
    if (value != null) {
      setState(() {
        filtroSelecionado = value;
      });
      int dias = 0;
      switch (filtroSelecionado) {
        case "Semanal":
          dias = 7;
          break;
        case "15 dias":
          dias = 15;
          break;
        case "Mensal":
          dias = 30;
          break;
      }
      final response = await controller.findStoreDashboard(dias);
      setState(() {
        sellerDashboardResponse = response;
      });
    }
  }

  void onPressedVerPedidos() {
    Provider.of<AuthProvider>(context, listen: false).mudarAba(2);
  }
}
