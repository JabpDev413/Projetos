import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class WidgestProdutoDialog extends StatelessWidget {
  const WidgestProdutoDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: context.percentWidth(0.4),
          child: TextField(decoration: InputDecoration(labelText: "Nome")),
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
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            SizedBox(
              width: context.percentWidth(0.19),
              child: TextField(
                decoration: InputDecoration(labelText: "Preço (R\$)"),
              ),
            ),
            SizedBox(
              width: context.percentWidth(0.2),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Tamanho / Unidade",
                  hintText: "Ex: 500g, 1L",
                ),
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
            child: DropdownButton<String>(
              hint: Text("Categorias"),
              // value: "selecione",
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
              items: const [
                DropdownMenuItem(value: "selecione", child: Text("Selecione")),
                DropdownMenuItem(
                  value: "refrigerantes",
                  child: Text("Refrigerantes"),
                ),
                DropdownMenuItem(value: "carnes", child: Text("Carnes")),
                DropdownMenuItem(value: "sushi", child: Text("Sushi")),
              ],
              onChanged: (value) {},
            ),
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
                value: true,
                onChanged: (value) {},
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
