import 'package:flutter/material.dart';
import 'package:innamoratoapp/core/ui/style/custom_colors.dart';
import 'package:innamoratoapp/core/ui/style/fontes_letras.dart';
import 'package:innamoratoapp/core/ui/style/size_extension.dart';

class ItemDetalhe extends StatelessWidget {
  final Map<String, dynamic> produto;
  const ItemDetalhe({super.key, required this.produto});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalhes Do Item')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: context.percentWidth(0.6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "${produto['nome']}",
                      style: context.cusotomFontes.black.copyWith(
                        color: ColorsConstants.letrasColor,
                        fontSize: 20,
                      ),
                    ),
                    Text(
                      'R\$${produto['preco'].toString().replaceAll(".", ",")}',
                      style: context.cusotomFontes.semiBold.copyWith(
                        color: ColorsConstants.iconeErrorColor,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                produto['descricao'],
                style: context.cusotomFontes.medium.copyWith(
                  color: ColorsConstants.letrasColor,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
