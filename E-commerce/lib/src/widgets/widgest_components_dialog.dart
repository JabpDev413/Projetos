// ignore_for_file: deprecated_member_use

import 'dart:math';
import 'dart:typed_data';

import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/style/fontes_letras.dart';
import 'package:ecommerce/src/models/categorias_model.dart';
import 'package:flutter/material.dart';

class WidgestComponentsDialog extends StatelessWidget {
  final TextEditingController nomeController;
  final TextEditingController descricaoController;
  final TextEditingController precoController;
  final TextEditingController tamanhoController;
  final TextEditingController unidadeController;
  final TextEditingController precoPromocional;
  final TextEditingController estoqueController;
  final String categoriaController;
  final bool ativoController;
  final List<CategoriasModel> categorias;
  final Function(String?)? onChangedCategoria;
  final Function(bool)? onChangedAtivo;
  final Uint8List? fotoSelecionada;
  // final String? fotoBase64;
  final Function()? onTapImage;
  final Function(bool)? onChangedPromocao;
  final bool produtoPromocao;
  final double? width;
  final double? widthR;
  final double? widthF;
  final String fotoAtual;
  const WidgestComponentsDialog({
    super.key,
    required this.nomeController,
    required this.descricaoController,
    required this.precoController,
    required this.tamanhoController,
    required this.unidadeController,
    required this.categoriaController,
    required this.ativoController,
    this.onChangedCategoria,
    this.onChangedAtivo,
    this.fotoSelecionada,
    // this.fotoBase64,
    this.onTapImage,
    this.onChangedPromocao,
    required this.produtoPromocao,
    required this.precoPromocional,
    required this.categorias,
    this.width,
    this.widthR,
    this.widthF,
    required this.estoqueController,
    required this.fotoAtual,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              backgroundColor: CustomColors.backgroundWidgetColor,
              maxRadius: 50,
              backgroundImage: fotoSelecionada != null
                  ? MemoryImage(fotoSelecionada!)
                  : NetworkImage(fotoAtual),
              child: fotoSelecionada == null && fotoAtual == ""
                  ? Icon(
                      Icons.checkroom,
                      size: 50,
                      color: CustomColors.backgroundColor,
                    )
                  : null,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onTapImage,
                child: CircleAvatar(
                  backgroundColor: CustomColors.screenColor,
                  radius: 18,
                  child: Icon(
                    Icons.camera_alt,
                    size: 22,
                    color: CustomColors.primaryColor,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: width ?? 450,
          child: TextField(
            decoration: InputDecoration(hintText: "Nome"),
            controller: nomeController,
            textCapitalization: TextCapitalization.words,
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: width ?? 450,
          child: TextField(
            decoration: InputDecoration(
              hintText: "Descrição",
              isDense: true,
              alignLabelWithHint: true,
            ),
            maxLines: 3,
            controller: descricaoController,
            textCapitalization: TextCapitalization.words,
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: width ?? 450,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SizedBox(
                width: widthR ?? 220,
                child: TextField(
                  decoration: InputDecoration(hintText: "Preço (R\$)"),
                  controller: precoController,
                  keyboardType: TextInputType.numberWithOptions(decimal: true),
                ),
              ),
              SizedBox(
                width: widthR ?? 220,
                child: TextField(
                  decoration: InputDecoration(hintText: "Tamanho/s"),
                  controller: tamanhoController,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: 48,
          width: width ?? 450,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: CustomColors.primaryColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: CustomColors.backgroundColor.withOpacity(0.6),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              // hint: Text("Categorias"),
              value: categoriaController,
              dropdownColor: CustomColors.backgroundWidgetColor,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: CustomColors.backgroundColor,
              ),
              isDense: true,
              style: TextStyle(
                color: CustomColors.backgroundColor,
                fontSize: 14,
              ),
              items: [
                DropdownMenuItem(
                  value: "", // Valor vazio para representar "Todas"
                  child: Text(""),
                ),
                ...(categorias).map((item) {
                  return DropdownMenuItem(
                    value: item.nome,
                    child: Text(item.descricao),
                  );
                }),
              ],
              onChanged: onChangedCategoria,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: produtoPromocao == false ? 50 : 160,
          width: width ?? 450,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: CustomColors.actionsColor.withOpacity(0.1),
            border: Border.all(
              color: CustomColors.actionsColor.withOpacity(0.4),
            ),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      children: [
                        Icon(
                          Icons.local_offer_outlined,
                          size: 20,
                          color: CustomColors.actionsColor,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Produto em promoção",
                          style: TextStyle(color: CustomColors.actionsColor),
                        ),
                      ],
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      // activeColor: ColorsConstants.laranja,
                      activeColor: CustomColors.primaryColor,
                      activeTrackColor: CustomColors.actionsColor,
                      value: produtoPromocao,
                      onChanged: onChangedPromocao,
                    ),
                  ),
                ],
              ),
              Visibility(
                visible: produtoPromocao == true,
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "Preço promocional (R\$)",
                    ),
                    controller: precoPromocional,
                    keyboardType: TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: 300,
          child: TextField(
            decoration: InputDecoration(hintText: "Estoque (unidade)"),
            controller: estoqueController,
            keyboardType: TextInputType.number,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Transform.scale(
              scale: 0.8,
              child: Switch(
                // activeColor: ColorsConstants.laranja,
                activeThumbColor: CustomColors.black,
                activeTrackColor: CustomColors.actionsColor,
                value: ativoController,
                onChanged: onChangedAtivo,
              ),
            ),
            Text(
              "Produto ativo",
              style: context.cusotomFontes.textRegular.copyWith(
                fontSize: 16,
                color: CustomColors.backgroundColor,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
