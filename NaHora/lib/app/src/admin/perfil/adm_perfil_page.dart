import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';

class AdmPerfilPage extends StatefulWidget {
  const AdmPerfilPage({super.key});

  @override
  State<AdmPerfilPage> createState() => _AdmPerfilPageState();
}

class _AdmPerfilPageState extends State<AdmPerfilPage> {
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, c) {
        bool isMobile = c.maxWidth < 1000;
        return Scaffold(
          body: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  width: isMobile == false
                      ? context.percentWidth(0.3)
                      : context.percentWidth(0.4),
                  child: Text(
                    "Perfil do Administrador",
                    style: context.cusotomFontes.textExtraBold.copyWith(
                      fontSize: 24,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 34),
              Center(
                child: Container(
                  height: context.percentHeight(0.5),
                  width: isMobile == false
                      ? context.percentWidth(0.3)
                      : context.percentWidth(0.4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: ColorsConstants.primaryColor.withOpacity(0.3),
                    ),
                    color: ColorsConstants.black.withOpacity(0.9),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              child: Text("AD", style: TextStyle(fontSize: 24)),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Administrador",
                                  style: context.cusotomFontes.textBold
                                      .copyWith(fontSize: 18),
                                ),
                                Text(
                                  "admin@delivery.com",
                                  style: context.cusotomFontes.textRegular
                                      .copyWith(
                                        fontSize: 14,
                                        color: ColorsConstants.primaryColor
                                            .withOpacity(0.4),
                                      ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: context.percentWidth(0.8),
                          child: TextField(
                            decoration: InputDecoration(labelText: "Nome"),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: context.percentWidth(0.8),
                          child: TextField(
                            decoration: InputDecoration(labelText: "E-mail"),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: context.percentWidth(0.8),
                          child: TextField(
                            decoration: InputDecoration(
                              labelText: "Nova Senha",
                              hintText: "Deixe em branco para manter",
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                        SizedBox(
                          width: context.percentWidth(0.8),
                          child: ElevatedButton(
                            style: ButtonStyle(
                              backgroundColor: WidgetStateProperty.all(
                                ColorsConstants.laranja,
                              ),
                            ),
                            onPressed: () {},
                            child: Text(
                              "Salvar Alterações",
                              style: context.cusotomFontes.textBold.copyWith(
                                color: ColorsConstants.primaryColor,
                              ),
                            ),
                          ),
                        ),
                      ],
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
