import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/ui/base/base_state.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/fontes_letras.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';
import 'package:innamoratoapp/src/pages/pedidos/pedidos_controller.dart';

class PedidosPage extends StatefulWidget {
  const PedidosPage({super.key});

  @override
  State<PedidosPage> createState() => _PedidosPageState();
}

class _PedidosPageState extends BaseState<PedidosPage, PedidosController> {
  List<Map<String, dynamic>> pedidos = [];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      final response = await controller.buscaNrPedido();
      setState(() {
        pedidos = response;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      body: Center(
        child: SizedBox(
          width: context.percentWidth(0.9),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: pedidos.length,
                  itemBuilder: (context, index) {
                    Map<String, dynamic> pedido = pedidos[index];
                    List<Map<String, dynamic>> itens = pedido['itens'];

                    return SizedBox(
                      width: context.percentWidth(0.6),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Numero do pedido",
                                style: context.cusotomFontes.black.copyWith(
                                  color: ColorsConstants.azulColor,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                itens
                                    .map(
                                      (i) => "${i['quantidade']}x ${i['nome']}",
                                    )
                                    .join(', '),
                                style: context.cusotomFontes.medium.copyWith(
                                  color: ServiceColors.reformaConstrucao,
                                  fontSize: 14,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                "Tempo de preparo",
                                style: context.cusotomFontes.bold.copyWith(
                                  color: ColorsConstants.secundaryColor,
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
