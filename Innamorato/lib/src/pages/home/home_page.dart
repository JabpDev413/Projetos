import 'package:flutter/material.dart';
import 'package:innamorato/core/router/rotas.dart';
import 'package:innamorato/core/ui/style/custom_colors.dart';
import 'package:innamorato/core/ui/style/fontes_letras.dart';
import 'package:innamorato/core/ui/style/size_extension.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pedidos')),
      drawer: Drawer(
        backgroundColor: ColorsConstants.primaryColor,
        child: Stack(
          children: [
            ListView(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.menu_book_outlined,
                    color: ServiceColors.servicosDomesticos,
                  ),
                  title: Text(
                    "Cardapios",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    Navigator.of(context).pushNamed(Rotas.cardapio);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.table_chart_outlined,
                    color: ServiceColors.reparosManutencao,
                  ),
                  title: Text(
                    "Modalidades",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    Navigator.of(context).pushNamed(Rotas.modalidade);
                  },
                ),
                ListTile(
                  leading: Icon(
                    Icons.apple_rounded,
                    color: ServiceColors.tecnologia,
                  ),
                  title: Text(
                    "Produtos",
                    style: context.cusotomFontes.semiBold.copyWith(
                      color: ColorsConstants.letrasColor,
                    ),
                  ),
                  onTap: () async {
                    // Navigator.of(context).pushNamed(Rotas.dentista);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 24),
            Expanded(
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return Center(
                    child: SizedBox(
                      width: context.percentWidth(0.5),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Nr pedido',
                                    style: context.cusotomFontes.black.copyWith(
                                      color: ColorsConstants.azulColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                  Text(
                                    'Descriçãooooooooooooooooooooooooooooooooo....',
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color: ColorsConstants.letrasColor,
                                          fontSize: 14,
                                        ),
                                  ),
                                  Text(
                                    'Mesa',
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color: ColorsConstants.letrasColor,
                                          fontSize: 14,
                                        ),
                                  ),
                                  Text(
                                    'Preço',
                                    style: context.cusotomFontes.medium
                                        .copyWith(
                                          color:
                                              ServiceColors.reformaConstrucao,
                                          fontSize: 14,
                                        ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  TextButton(
                                    onPressed: () {},
                                    child: Row(
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              'Pronto',
                                              style: context.cusotomFontes.bold
                                                  .copyWith(
                                                    color: ServiceColors
                                                        .mudancaTransporte,
                                                  ),
                                            ),
                                            Icon(
                                              Icons.check_circle,
                                              color: ServiceColors
                                                  .mudancaTransporte,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 14),
                                  TextButton(
                                    onPressed: () {},
                                    child: Row(
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              'Cancelado',
                                              style: context.cusotomFontes.bold
                                                  .copyWith(
                                                    color:
                                                        ServiceColors.seguranca,
                                                  ),
                                            ),
                                            Icon(
                                              Icons.cancel,
                                              color: ServiceColors.seguranca,
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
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
    );
  }
}
