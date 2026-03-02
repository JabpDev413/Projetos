import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/models/pagamento_model.dart';
import 'package:nahora/app/src/models/produto_model.dart';
import 'package:nahora/app/src/models/sacola_model.dart';
import 'package:nahora/app/src/page/pagamento/pagamento_controller.dart';
import 'package:nahora/app/src/page/pagamento/pagamento_state.dart';
import 'package:nahora/app/src/page/pagamento/widgets/metodos_pagamento_field.dart';

class PagamentoPage extends StatefulWidget {
  const PagamentoPage({super.key});

  @override
  State<PagamentoPage> createState() => _PagamentoPageState();
}

class _PagamentoPageState
    extends BaseState<PagamentoPage, PagamentoController> {
  List<ProdutoModel> produtos = [];
  List<SacolaModel> sacola = [];
  double total = 0.0;
  List<PagamentoModel> metodosPagamento = [];
  final paymentTypeValid = ValueNotifier<bool>(true);
  int? pyamentTypeId;
  bool statusPix = false;
  String qrCodeBase64 = '';
  String copiaCola = '';

  @override
  void onReady() async {
    super.onReady();
    final response = await controller.listarMetodosPagamento();
    setState(() {
      metodosPagamento = response;
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final route = ModalRoute.of(context);
      final arguments =
          (route!.settings.arguments ?? <String, dynamic>{}) as Map;
      setState(() {
        produtos = arguments['produtos'];
        total = arguments['valorTotal'];
        sacola = arguments['sacola'];
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final brightness = MediaQuery.of(context).platformBrightness;
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: BlocConsumer<PagamentoController, PagamentoState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            success: () => showSuccess('SUCESSO'),
            // atualizaSacola: hideLoader,
            // removerProduto: hideLoader,
            failure: () {
              showError(state.errorMessage ?? 'INTERNAL_ERROR');
              hideLoader();
            },
          );
        },
        builder: (context, state) {
          return SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                BlocSelector<
                  PagamentoController,
                  PagamentoState,
                  List<PagamentoModel>
                >(
                  selector: (state) => metodosPagamento,
                  builder: (context, paymentTypes) {
                    return ValueListenableBuilder(
                      valueListenable: paymentTypeValid,
                      builder: (_, paymentTypeValidValue, child) {
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: MetodosPagamentoField(
                            title: 'Formas de pagamentos',
                            paymentTypes: paymentTypes,
                            valueChanged: (value) async {
                              pyamentTypeId = value;
                              if (metodosPagamento.any(
                                (e) => e.id == pyamentTypeId && e.sigla == "P",
                              )) {
                                await controller.gerarPix(total);
                                if (state
                                    .gerarPixResponse!
                                    .qrCodeBase64!
                                    .isNotEmpty) {
                                  setState(() {
                                    qrCodeBase64 =
                                        state.gerarPixResponse?.qrCodeBase64 ??
                                        "";
                                    copiaCola =
                                        state.gerarPixResponse!.qrCode ?? "";
                                  });
                                }
                              }
                            },
                            valid: paymentTypeValidValue,
                            valueSelect: pyamentTypeId.toString(),
                          ),
                        );
                      },
                    );
                  },
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Visibility(
                    visible: metodosPagamento.any(
                      (e) => e.id == pyamentTypeId && e.sigla == "P",
                    ),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      height: 200,
                      width: 200,
                      decoration: BoxDecoration(
                        color: ColorsConstants.primaryColor,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: ColorsConstants.letrasColor,
                            blurRadius: 8,
                            offset: Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Image.memory(
                        base64Decode(state.gerarPixResponse!.qrCode ?? ""),
                        width: 220,
                        height: 220,
                        fit: BoxFit.cover,
                        color: ColorsConstants.primaryColor,
                        colorBlendMode: BlendMode.modulate,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Visibility(
                  visible: metodosPagamento.any(
                    (e) => e.id == pyamentTypeId && e.sigla == "P",
                  ),
                  child: ElevatedButton(
                    onPressed: () {
                      if (copiaCola.isNotEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Chave PIX copiada!'),
                            duration: Duration(seconds: 2),
                          ),
                        );
                      }
                    },
                    child: Text(
                      'Copiar chave PIX',
                      style: context.cusotomFontes.textBold.copyWith(
                        color: ColorsConstants.letrasColor,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: brightness != Brightness.light
                            ? ColorsConstants.cardColor
                            : ColorsConstants.letrasColor,
                      ),
                    ),
                    height: context.percentHeight(0.3),
                    width: context.percentWidth(1),
                    child: Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: ListView.builder(
                        itemCount: produtos.length,
                        itemBuilder: (context, index) {
                          ProdutoModel produto = produtos[index];
                          return Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                produto.nome,
                                style: context.cusotomFontes.textBold,
                              ),
                              Text("R\$ ${produto.preco.toString()}"),
                            ],
                          );
                        },
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 14.0),
                  child: Align(
                    alignment: Alignment.centerRight,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text('Total', style: context.cusotomFontes.textBold),
                        const SizedBox(width: 15),
                        Text("R\$ ${total.toString()}"),
                      ],
                    ),
                  ),
                ),

                Padding(
                  padding: EdgeInsetsGeometry.only(bottom: 25),
                  child: Visibility(
                    visible: metodosPagamento.any(
                      (e) =>
                          e.id == pyamentTypeId && e.sigla != "P" || statusPix,
                    ),
                    child: ElevatedButton(
                      onPressed: () {},
                      child: Text(
                        'Finalizar pedido',
                        style: context.cusotomFontes.textBold.copyWith(
                          color: ColorsConstants.letrasColor,
                        ),
                        overflow: TextOverflow.visible,
                      ),
                    ),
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
