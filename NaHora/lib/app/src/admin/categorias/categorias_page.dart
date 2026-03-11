// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/src/admin/categorias/widgets/widgest_categoria_dialog.dart';
import 'package:nahora/app/src/widgets/adm_show_dialog.dart';

class CategoriasPage extends StatefulWidget {
  const CategoriasPage({super.key});

  @override
  State<CategoriasPage> createState() => _CategoriasPageState();
}

class _CategoriasPageState extends State<CategoriasPage> {
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    int crossAxisCount;

    if (width < 600) {
      crossAxisCount = 1;
    } else if (width < 900) {
      crossAxisCount = 2;
    } else if (width < 1200) {
      crossAxisCount = 3;
    } else {
      crossAxisCount = 4;
    }

    double cardWidth = (width / crossAxisCount) - 20;
    return LayoutBuilder(
      builder: (context, c) {
        bool isMobile = c.maxWidth < 800;
        return Scaffold(
          body: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(20.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Categorias",
                          style: context.cusotomFontes.textExtraBold.copyWith(
                            fontSize: 24,
                          ),
                        ),
                        SizedBox(
                          width: isMobile ? context.percentWidth(0.6) : null,
                          child: Text(
                            "Gerencie o cardápio do seu estabelecimento",
                            style: context.cusotomFontes.textBoldItalic
                                .copyWith(
                                  fontSize: 16,
                                  color: ColorsConstants.primaryColor
                                      .withOpacity(0.5),
                                  overflow: isMobile
                                      ? TextOverflow.ellipsis
                                      : TextOverflow.visible,
                                ),
                          ),
                        ),
                      ],
                    ),
                    ElevatedButton(
                      style: ButtonStyle(
                        backgroundColor: WidgetStateProperty.all(
                          ColorsConstants.laranja,
                        ),
                      ),
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return AdmShowDialog(
                              titleDialog: "Nova Categoria",
                              titleButton: "Criar Categoria",
                              widgets: [WidgestCategoriaDialog()],
                            );
                          },
                        );
                      },
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(
                            Icons.add,
                            size: isMobile ? 13 : 20,
                            color: ColorsConstants.primaryColor,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            "Nova Categoria",
                            style: context.cusotomFontes.textItalic.copyWith(
                              fontSize: isMobile ? 12 : 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: List.generate(
                  10,
                  (index) => SizedBox(
                    width: cardWidth,
                    child: Card(
                      color: ColorsConstants.black.withOpacity(0.8),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,

                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  backgroundColor:
                                      ColorsConstants.appBarVeganColor,
                                  radius: 8,
                                ),
                                const SizedBox(width: 8),
                                Text("Card $index"),
                              ],
                            ),
                            Row(
                              children: [
                                IconButton(
                                  onPressed: () {},
                                  icon: Icon(
                                    Icons.edit,
                                    size: 20,
                                    color: ColorsConstants.primaryColor,
                                  ),
                                ),
                                Transform.scale(
                                  scale: 0.7,
                                  child: Switch(
                                    // activeColor: ColorsConstants.laranja,
                                    activeThumbColor: ColorsConstants.black,
                                    activeTrackColor: ColorsConstants.laranja,
                                    value: true,
                                    onChanged: (value) {},
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
