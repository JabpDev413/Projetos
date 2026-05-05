import 'dart:developer';

import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/src/dto/response/customer_dashboard_response.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_controller.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/dashboard_customer_state.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/widgets/widget_dashboard_customer_mobile.dart';
import 'package:ecommerce/src/pages/customer/dashboardCustomer/widgets/widget_dashboard_customer_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DashboardCustomerPage extends StatefulWidget {
  const DashboardCustomerPage({super.key});

  @override
  State<DashboardCustomerPage> createState() => _DashboardCustomerPageState();
}

class _DashboardCustomerPageState
    extends BaseState<DashboardCustomerPage, DashboardCustomerController> {
  bool isHovered = false;
  int? idCardFocado;
  List<CustomerDashboardResponse> productsList = [];

  @override
  void onReady() async {
    super.onReady();
    await controller.findProductsToCustomer();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<DashboardCustomerController, DashboardCustomerState>(
      listener: (context, state) {
        switch (state.status) {
          case DashboardCustomerStatus.loading:
            showLoader();
            break;
          case DashboardCustomerStatus.failure:
            showError(
              state.errorMessage ?? "Erro não informado!",
              _getAlignment(),
            );
            hideLoader();
            break;
          case DashboardCustomerStatus.success:
            hideLoader();
            break;
          case DashboardCustomerStatus.loaded:
            productsList = state.productsList;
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
    // 1. Verificação PRIORITÁRIA: WEB
    if (kIsWeb) {
      return WidgetDashboardCustomerWeb(
        isHovered: isHovered,
        productsList: productsList,
        onEnter: (value) {
          onEnter(value);
        },
        onExit: (value) {
          onExit();
        },
        idCardFocado: idCardFocado,
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return WidgetDashboardCustomerMobile(
      isHovered: isHovered,
      productsList: productsList,
      onEnter: (value) {
        onEnter(value);
      },
      onExit: () {
        onExit();
      },
      idCardFocado: idCardFocado,
    );
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }

  void onEnter(int id) {
    setState(() {
      idCardFocado = id; // Guarda o ID do card específico
    });
  }

  void onExit() {
    setState(() {
      idCardFocado = null; // Limpa o foco
    });
  }
}
