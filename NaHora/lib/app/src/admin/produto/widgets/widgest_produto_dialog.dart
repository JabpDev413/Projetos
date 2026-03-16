// ignore_for_file: deprecated_member_use

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/models/adm_categorias_model.dart';

class WidgestProdutoDialog extends StatelessWidget {
  final TextEditingController nomeController;
  final TextEditingController descricaoController;
  final TextEditingController precoController;
  final TextEditingController tamanhoController;
  final TextEditingController unidadeController;
  final TextEditingController precoPromocional;
  final int categoriaController;
  final bool ativoController;
  final List<AdmCategoriasModel> categorias;
  final Function(int?)? onChangedCategoria;
  final Function(bool)? onChangedAtivo;
  final Uint8List? fotoSelecionada;
  // final String? fotoBase64;
  final Function()? onTapImage;
  final Function(bool)? onChangedPromocao;
  final bool produtoPromocao;
  const WidgestProdutoDialog({
    super.key,
    required this.nomeController,
    required this.descricaoController,
    required this.precoController,
    required this.tamanhoController,
    required this.unidadeController,
    required this.categoriaController,
    required this.ativoController,
    required this.categorias,
    this.onChangedCategoria,
    this.onChangedAtivo,
    this.fotoSelecionada,
    // this.fotoBase64,
    this.onTapImage,
    this.onChangedPromocao,
    required this.produtoPromocao,
    required this.precoPromocional,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            CircleAvatar(
              backgroundColor: ColorsConstants.letrasColor,
              maxRadius: 50,
              backgroundImage: fotoSelecionada != null
                  ? MemoryImage(fotoSelecionada!)
                  : null,
              child: fotoSelecionada == null
                  ? Icon(
                      Icons.lunch_dining_outlined,
                      size: 50,
                      color: ColorsConstants.primaryColor.withOpacity(0.7),
                    )
                  : null,
            ),
            Positioned(
              bottom: 0,
              right: 0,
              child: GestureDetector(
                onTap: onTapImage,
                child: CircleAvatar(
                  backgroundColor: ColorsConstants.laranja,
                  radius: 18,
                  child: Icon(
                    Icons.camera_alt,
                    size: 22,
                    color: ColorsConstants.black,
                  ),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: context.percentWidth(0.4),
          child: TextField(
            decoration: InputDecoration(labelText: "Nome"),
            controller: nomeController,
            textCapitalization: TextCapitalization.words,
          ),
        ),
        const SizedBox(height: 14),
        SizedBox(
          width: context.percentWidth(0.4),
          child: TextField(
            decoration: InputDecoration(
              labelText: "Descrição",
              isDense: true,
              alignLabelWithHint: true,
            ),
            maxLines: 3,
            controller: descricaoController,
            textCapitalization: TextCapitalization.words,
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: context.percentWidth(0.13),
              child: TextField(
                decoration: InputDecoration(labelText: "Preço (R\$)"),
                controller: precoController,
              ),
            ),
            SizedBox(
              width: context.percentWidth(0.12),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Tamanho",
                  hintText: "Ex: 500, 1",
                ),
                controller: tamanhoController,
              ),
            ),
            SizedBox(
              width: context.percentWidth(0.12),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Unidade",
                  hintText: "Ex: g(gramas), L(litros)",
                ),
                controller: unidadeController,
                textCapitalization: TextCapitalization.characters,
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        Container(
          height: 48,
          width: context.percentWidth(0.4),
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: ColorsConstants.letrasColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: ColorsConstants.cardColor.withOpacity(0.6),
            ),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<int>(
              // hint: Text("Categorias"),
              value: categoriaController,
              dropdownColor: ColorsConstants.letrasColor,
              icon: Icon(
                Icons.keyboard_arrow_down,
                color: ColorsConstants.primaryColor,
              ),
              isDense: true,
              style: TextStyle(
                color: ColorsConstants.primaryColor,
                fontSize: 14,
              ),
              items: [
                DropdownMenuItem(
                  value: 0, // Valor vazio para representar "Todas"
                  child: Text(""),
                ),
                ...(categorias).map((item) {
                  return DropdownMenuItem(
                    value: item.id,
                    child: Text(item.nome ?? ""),
                  );
                }),
              ],
              onChanged: onChangedCategoria,
            ),
          ),
        ),
        const SizedBox(height: 14),
        Container(
          height: produtoPromocao == false ? 50 : 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: ColorsConstants.laranja.withOpacity(0.1),
            border: Border.all(color: ColorsConstants.laranja.withOpacity(0.4)),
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
                          color: ColorsConstants.laranja,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          "Produto em promoção",
                          style: TextStyle(color: ColorsConstants.laranja),
                        ),
                      ],
                    ),
                  ),
                  Transform.scale(
                    scale: 0.8,
                    child: Switch(
                      // activeColor: ColorsConstants.laranja,
                      activeThumbColor: ColorsConstants.black,
                      activeTrackColor: ColorsConstants.laranja,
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
                      labelText: "Preço promocional (R\$)",
                    ),
                    controller: precoPromocional,
                  ),
                ),
              ),
            ],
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
                activeThumbColor: ColorsConstants.black,
                activeTrackColor: ColorsConstants.laranja,
                value: ativoController,
                onChanged: onChangedAtivo,
              ),
            ),
            Text(
              "Produto ativo",
              style: context.cusotomFontes.textRegular.copyWith(fontSize: 16),
            ),
          ],
        ),
      ],
    );
  }
}
