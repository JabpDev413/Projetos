// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:nahora/app/core/router/rotas.dart';
import 'package:nahora/app/core/ui/base/base_state.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';
import 'package:nahora/app/src/client/models/pagamento_model.dart';
import 'package:nahora/app/src/client/models/produto_model.dart';
import 'package:nahora/app/src/client/models/sacola_model.dart';
import 'package:nahora/app/src/client/page/pagamento/models/cliente_pedido_request.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_controller.dart';
import 'package:nahora/app/src/client/page/pagamento/pagamento_state.dart';
import 'package:nahora/app/src/client/page/pagamento/widgets/metodos_pagamento_field.dart';
import 'package:nahora/app/src/provider/auth_provider.dart';
import 'package:nahora/app/src/provider/web_socket_provider.dart';
import 'package:provider/provider.dart';

class PagamentoPage extends StatefulWidget {
  const PagamentoPage({super.key});

  @override
  State<PagamentoPage> createState() => _PagamentoPageState();
}

class _PagamentoPageState
    extends BaseState<PagamentoPage, PagamentoController> {
  List<ProdutoModel> produtos = [];
  List<SacolaModel> sacola = [];
  double subTotal = 0.0;
  double total = 0.0;
  List<PagamentoModel> metodosPagamento = [];
  final paymentTypeValid = ValueNotifier<bool>(true);
  int? pyamentTypeId;
  String? sigla;
  bool statusPix = false;
  String qrCodeBase64 = '';
  String copiaCola = '';
  final enderecoController = TextEditingController();
  final coordenadasController = TextEditingController();
  final complementoController = TextEditingController();
  final taxaEntregaController = TextEditingController();
  final trocoController = TextEditingController();
  final obsController = TextEditingController();

  bool entrega = true;
  bool troco = false;

  @override
  void onReady() async {
    super.onReady();
    final response = await controller.listarMetodosPagamento();
    setState(() {
      metodosPagamento = response;
    });
    calcularTotal();
  }

  @override
  void dispose() {
    enderecoController.dispose();
    coordenadasController.dispose();
    super.dispose();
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
        subTotal = arguments['valorTotal'];
        sacola = arguments['sacola'];
        controller.setSacola(sacola);
        enderecoController.text =
            Provider.of<AuthProvider>(
              context,
              listen: false,
            ).usuarioModel.endereco ??
            "";
        taxaEntregaController.text = "R\$${15}";
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pagamento')),
      body: BlocConsumer<PagamentoController, PagamentoState>(
        listener: (context, state) {
          state.status.matchAny(
            any: hideLoader,
            loading: showLoader,
            loaded: hideLoader,
            refresh: hideLoader,
            success: () {
              Provider.of<WebSocketProvider>(
                context,
                listen: false,
              ).sendNotificacao();
              Navigator.of(
                context,
              ).pushNamedAndRemoveUntil(Rotas.home, (route) => false);
            },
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
                                    troco = false;
                                    sigla = "P";
                                  });
                                }
                              }
                              if (metodosPagamento.any(
                                (e) => e.id == pyamentTypeId && e.sigla == "D",
                              )) {
                                setState(() {
                                  troco = !troco;
                                  sigla = "";
                                });
                              } else {
                                setState(() {
                                  troco = false;
                                  sigla = "";
                                });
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Checkbox(
                      value: entrega,
                      shape: BeveledRectangleBorder(
                        borderRadius: BorderRadiusGeometry.circular(4),
                        side: BorderSide(color: ColorsConstants.focusColor),
                      ),
                      checkColor: ThemeSistema().temaSistema(context)
                          ? ColorsConstants.letrasColor
                          : ColorsConstants.primaryColor,

                      onChanged: (value) {
                        setState(() {
                          entrega = !entrega;
                        });
                        calcularTotal();
                      },
                      activeColor: ThemeSistema().temaSistema(context)
                          ? ColorsConstants.cardColor
                          : ColorsConstants.focusColor,
                    ),
                    Text(
                      "Entregar no meu endereço",
                      style: TextStyle(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.cardColor
                            : ColorsConstants.focusColor,
                      ),
                    ),
                  ],
                ),
                entrega
                    ? Column(
                        children: [
                          SizedBox(
                            width: context.percentWidth(0.95),
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                labelText: "Endereço para entrega",
                              ),
                              cursorColor: ThemeSistema().temaSistema(context)
                                  ? ColorsConstants.cardColor
                                  : ColorsConstants.letrasColor,
                              cursorHeight: 18,
                              controller: enderecoController,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(left: 16, right: 16),
                            child: Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () async {
                                  try {
                                    await pegarLocalizacao(
                                      enderecoController: enderecoController,
                                      coordenadasController:
                                          coordenadasController,
                                    );
                                    if (enderecoController.text.isEmpty) {
                                      setState(() {
                                        enderecoController.text =
                                            coordenadasController.text;
                                      });
                                    }
                                  } catch (e) {
                                    log("Erro ao obter localização: $e");
                                  }
                                },
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.location_on,
                                      color: ThemeSistema().temaSistema(context)
                                          ? ColorsConstants.cardColor
                                          : ColorsConstants.letrasColor,
                                    ),
                                    Text(
                                      'Localização Atual',
                                      style: context.cusotomFontes.textRegular
                                          .copyWith(
                                            color:
                                                ThemeSistema().temaSistema(
                                                  context,
                                                )
                                                ? ColorsConstants.cardColor
                                                : ColorsConstants.focusColor,
                                          ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          SizedBox(
                            width: context.percentWidth(0.95),
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                labelText: "Complemento",
                              ),
                              cursorColor: ThemeSistema().temaSistema(context)
                                  ? ColorsConstants.cardColor
                                  : ColorsConstants.letrasColor,
                              cursorHeight: 18,
                              controller: complementoController,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: context.percentWidth(0.95),
                            child: TextField(
                              enabled: false,
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                labelText: "Taxa de entrega",
                              ),
                              cursorColor: ThemeSistema().temaSistema(context)
                                  ? ColorsConstants.cardColor
                                  : ColorsConstants.letrasColor,
                              cursorHeight: 18,
                              controller: taxaEntregaController,
                            ),
                          ),

                          const SizedBox(height: 14),
                          Visibility(
                            visible: troco,
                            child: SizedBox(
                              width: context.percentWidth(0.95),
                              child: TextField(
                                decoration: InputDecoration(
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  labelText: "Informe se precisa de troco",
                                ),
                                cursorColor: ThemeSistema().temaSistema(context)
                                    ? ColorsConstants.cardColor
                                    : ColorsConstants.letrasColor,
                                cursorHeight: 18,
                                controller: trocoController,
                              ),
                            ),
                          ),
                          SizedBox(height: troco ? 14 : 0),
                          SizedBox(
                            width: context.percentWidth(0.95),
                            child: TextField(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                labelText: "Observação",
                              ),
                              cursorColor: ThemeSistema().temaSistema(context)
                                  ? ColorsConstants.cardColor
                                  : ColorsConstants.letrasColor,
                              cursorHeight: 18,
                              controller: obsController,
                            ),
                          ),
                        ],
                      )
                    : Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Pedido sera recolhido na loja.',
                            style: context.cusotomFontes.textBold.copyWith(
                              color: ThemeSistema().temaSistema(context)
                                  ? ColorsConstants.cardColor
                                  : ColorsConstants.focusColor,
                              fontSize: 16,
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
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.cardColor
                            : ColorsConstants.focusColor,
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
                                produto.nome ?? "",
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
                        Text("R\$ ${total.toStringAsFixed(2)}"),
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
                      onPressed: () async {
                        await finalizarPedido();
                      },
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

  void calcularTotal() {
    double taxa = 0.0;
    if (entrega) {
      final textoLimpo = taxaEntregaController.text
          .replaceAll("R\$", "")
          .trim();

      taxa = double.tryParse(textoLimpo) ?? 0.0;
      setState(() {
        total = subTotal + taxa;
      });
    } else {
      setState(() {
        total = subTotal;
      });
    }
  }

  Future<void> pegarLocalizacao({
    required TextEditingController enderecoController,
    required TextEditingController coordenadasController,
  }) async {
    try {
      // pega posição
      Position pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 15),
      );

      final lat = pos.latitude;
      final lon = pos.longitude;

      // salva coordenadas
      coordenadasController.text = "$lat,$lon";

      // chama API reversa
      final dio = Dio();

      final response = await dio.get(
        "https://nominatim.openstreetmap.org/reverse",
        queryParameters: {"format": "json", "lat": lat, "lon": lon},
        options: Options(
          headers: {
            "User-Agent": "app_delivery_flutter",
            "Accept": "application/json",
          },
        ),
      );

      final data = response.data;
      final endereco = data["display_name"] ?? "Endereço não encontrado";

      enderecoController.text = endereco;
    } catch (e) {
      debugPrint("Erro ao obter localização: $e");
    }
  }

  Future<void> finalizarPedido() async {
    double taxa = 0.0;
    if (entrega) {
      final textoLimpo = taxaEntregaController.text
          .replaceAll("R\$", "")
          .trim();

      taxa = double.tryParse(textoLimpo) ?? 0.0;
    }
    ClientePedidoRequest request = ClientePedidoRequest(
      subtotal: subTotal,
      taxaEntrega: taxa,
      troco: num.tryParse(trocoController.text) ?? 0.0,
      metodoPegamento: pyamentTypeId,
      entregar: entrega,
      endereco: enderecoController.text,
      observacoes: obsController.text,
      sacola: controller.state.sacola,
    );
    if (sigla == "P") {
      final statusPix = await controller.statusPix(
        controller.state.gerarPixResponse!.paymentId ?? 0,
      );
      if (statusPix) {
        await controller.criarPedido(request);
      } else {
        showInfo("Seu pagamento esta sendo processado.\nPor favor aguarde.");
        Future.delayed(const Duration(minutes: 1), () async {
          final statusPix2 = await controller.statusPix(
            controller.state.gerarPixResponse!.paymentId ?? 0,
          );
          if (statusPix2) {
            await controller.criarPedido(request);
          }
        });
      }
    } else {
      await controller.criarPedido(request);
    }
    Provider.of<WebSocketProvider>(context, listen: false).sendNotificacao();
  }
}
