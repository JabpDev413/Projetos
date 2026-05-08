// ignore_for_file: deprecated_member_use

import 'dart:developer';

import 'package:ecommerce/core/ui/base/base_state.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/models/payment_method_model.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_controller.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/payment_seller_state.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/widgets/widget_payment_seller_mobile.dart';
import 'package:ecommerce/src/pages/seller/paymentMethodSeller/widgets/widget_payment_seller_web.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PaymentSellerPage extends StatefulWidget {
  const PaymentSellerPage({super.key});

  @override
  State<PaymentSellerPage> createState() => _PaymentSellerPageState();
}

class _PaymentSellerPageState
    extends BaseState<PaymentSellerPage, PaymentSellerController> {
  bool isPix = false;
  bool isCC = false;
  bool isBL = false;

  List<PaymentMethodModel> paymentMethodList = [];

  @override
  void onReady() async {
    paymentMethodList = await controller.findPaymentMethod();
    super.onReady();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Metodos de pagamento'),
        backgroundColor: !ThemeSistema().temaSistema(context)
            ? CustomColors.backgroundColor
            : CustomColors.black.withOpacity(0.9),
      ),
      body: BlocConsumer<PaymentSellerController, PaymentSellerState>(
        listener: (context, state) {
          switch (state.status) {
            case PaymentSellerStatus.loading:
              showLoader();
              break;
            case PaymentSellerStatus.failure:
              showError(
                state.errorMessage ?? "Erro não informado!",
                _getAlignment(),
              );
              hideLoader();
              break;
            case PaymentSellerStatus.success:
              hideLoader();
              break;
            case PaymentSellerStatus.loaded:
              hideLoader();
              break;
            default:
              hideLoader();
          }
        },
        builder: (context, state) {
          return _buildPlatformLoading();
        },
      ),
    );
  }

  Widget _buildPlatformLoading() {
    final width = MediaQuery.of(context).size.width;
    // 1. Verificação PRIORITÁRIA: WEB
    if (width < 850) {
      return SingleChildScrollView(
        child: WidgetPaymentSellerMobile(
          isPix: paymentMethodList.any((pm) => pm.id == 1 && pm.ative),
          onChangedPix: (id, value) async {
            isPix = await habilitar(value);
            paymentMethodList = await controller.ativePaymentMethod(
              id ?? 0,
              isPix,
            );
            setState(() {
              paymentMethodList = paymentMethodList;
            });
          },
          isCC: paymentMethodList.any((pm) => pm.id == 2 && pm.ative),
          onChangedCC: (id, value) async {
            isCC = await habilitar(value);
            paymentMethodList = await controller.ativePaymentMethod(
              id ?? 0,
              isCC,
            );
            setState(() {
              paymentMethodList = paymentMethodList;
            });
          },

          isBL: paymentMethodList.any((pm) => pm.id == 3 && pm.ative),
          onChangedBL: (id, value) async {
            isBL = await habilitar(value);
            log(isBL.toString());
            paymentMethodList = await controller.ativePaymentMethod(
              id ?? 0,
              isBL,
            );
            setState(() {
              paymentMethodList = paymentMethodList;
            });
          },
        ),
      );
    }

    // 3. Se for Android ou outros (Mobile/Tablet)
    return SingleChildScrollView(
      child: WidgetPaymentSellerWeb(
        isPix: paymentMethodList.any((pm) => pm.id == 1 && pm.ative),
        onChangedPix: (id, value) async {
          isPix = await habilitar(value);
          paymentMethodList = await controller.ativePaymentMethod(
            id ?? 0,
            isPix,
          );
          setState(() {
            paymentMethodList = paymentMethodList;
          });
        },
        isCC: paymentMethodList.any((pm) => pm.id == 2 && pm.ative),
        onChangedCC: (id, value) async {
          isCC = await habilitar(value);
          paymentMethodList = await controller.ativePaymentMethod(
            id ?? 0,
            isCC,
          );
          setState(() {
            paymentMethodList = paymentMethodList;
          });
        },

        isBL: paymentMethodList.any((pm) => pm.id == 3 && pm.ative),
        onChangedBL: (id, value) async {
          isBL = await habilitar(value);
          log(isBL.toString());
          paymentMethodList = await controller.ativePaymentMethod(
            id ?? 0,
            isBL,
          );
          setState(() {
            paymentMethodList = paymentMethodList;
          });
        },
      ),
    );
  }

  Future<bool> habilitar(bool value) async {
    setState(() {
      value = !value;
    });
    return value;
  }

  Alignment _getAlignment() {
    if (kIsWeb) {
      return Alignment.bottomRight;
    } else {
      return Alignment.topRight;
    }
  }
}
