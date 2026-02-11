import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/router/rotas.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/fontes_letras.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';
import 'package:innamoratoapp/src/pages/payment/models/request_produto_quantidade.dart';

class OrdemPage extends StatefulWidget {
  final List<Map<String, dynamic>> ordem;
  final Function(List<Map<String, dynamic>> listaOrdenes)? onChanged;
  const OrdemPage({super.key, required this.ordem, this.onChanged});

  @override
  State<OrdemPage> createState() => _OrdemPageState();
}

class _OrdemPageState extends State<OrdemPage> {
  late List<Map<String, dynamic>> ordem;
  List<RequestProdutoQuantidade> produtoQuantidade = [];

  @override
  void initState() {
    super.initState();
    ordem = widget.ordem;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Carrinho')),
      body: Center(
        child: SizedBox(
          width: context.percentWidth(0.9),
          child: Column(
            children: [
              const SizedBox(height: 24),
              Expanded(
                child: ListView.builder(
                  itemCount: widget.ordem.length,
                  itemBuilder: (context, index) {
                    Map<String, dynamic> produto = widget.ordem[index];
                    final int qtd = produto['quantidade'];
                    final double preco = produto['preco'];
                    RequestProdutoQuantidade prodQtde =
                        RequestProdutoQuantidade(
                          produtoId: produto['id'],
                          quantidade: qtd,
                        );
                    produtoQuantidade.add(prodQtde);
                    final double subtotal = qtd * preco;
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: context.percentWidth(0.6),
                          child: Card(
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    produto['nome'],
                                    style: context.cusotomFontes.black.copyWith(
                                      color: ColorsConstants.azulColor,
                                      fontSize: 16,
                                    ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "Quantidade: $qtd  |  R\$ ${preco.toStringAsFixed(2).replaceAll('.', ',')}",
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color:
                                              ServiceColors.reformaConstrucao,
                                          fontSize: 14,
                                        ),
                                  ),

                                  const SizedBox(height: 4),

                                  Text(
                                    "Subtotal: R\$ ${subtotal.toStringAsFixed(2).replaceAll('.', ',')}",
                                    style: context.cusotomFontes.bold.copyWith(
                                      color: ColorsConstants.secundaryColor,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () {
                            removerItem(produto);
                          },
                          icon: Icon(
                            Icons.remove_circle_outline,
                            size: 30,
                            color: ColorsConstants.iconeErrorColor,
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              ElevatedButton(
                onPressed: () async {
                  Navigator.of(context).pushNamed(
                    Rotas.payment,
                    arguments: {
                      'total': calcularTotal()
                          .toStringAsFixed(2)
                          .replaceAll('.', ','),
                      'produtoQuantidade': produtoQuantidade,
                    },
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Total',
                      style: context.cusotomFontes.bold.copyWith(
                        fontSize: 18,
                        color: ColorsConstants.primaryColor,
                      ),
                    ),
                    Text(
                      'R\$ ${calcularTotal().toStringAsFixed(2).replaceAll('.', ',')}',
                      style: context.cusotomFontes.black.copyWith(
                        fontSize: 18,
                        color: ColorsConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }

  double calcularTotal() {
    double total = 0;

    for (var item in widget.ordem) {
      final int qtd = item['quantidade'];
      final double preco = item['preco'];
      total += qtd * preco;
    }

    return total;
  }

  void removerItem(Map<String, dynamic> produto) {
    setState(() {
      final index = widget.ordem.indexWhere((p) => p['id'] == produto['id']);

      if (index >= 0) {
        if (widget.ordem[index]['quantidade'] > 1) {
          widget.ordem[index]['quantidade']--;
        } else {
          widget.ordem.removeAt(index);
        }
      }
    });
  }
}
