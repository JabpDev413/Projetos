import 'package:flutter/material.dart';
import 'package:nahora/app/core/ui/style/custom_colors.dart';
import 'package:nahora/app/core/ui/style/fontes_letras.dart';
import 'package:nahora/app/core/ui/style/size_extension.dart';
import 'package:nahora/app/core/ui/theme/theme_sistema.dart';

class CustomCardPerfil extends StatelessWidget {
  final Widget? child;
  final String? nomeUsuario;
  final String? emailUsuario;
  final String? enderecoUsuario;
  final String? telefoneUsuario;
  final Function()? onPressedEditar;
  const CustomCardPerfil({
    super.key,
    this.child,
    this.nomeUsuario,
    this.emailUsuario,
    this.enderecoUsuario,
    this.telefoneUsuario,
    this.onPressedEditar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: context.percentWidth(1),
          decoration: BoxDecoration(
            border: Border.all(
              color: ThemeSistema().temaSistema(context)
                  ? ColorsConstants.primaryColor
                  : ColorsConstants.letrasColor,
            ),
            borderRadius: BorderRadius.circular(12),
            color: ThemeSistema().temaSistema(context)
                ? ColorsConstants.letrasColor
                : ColorsConstants.primaryColor,
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    CircleAvatar(child: child),
                    const SizedBox(width: 8),
                    Text(
                      nomeUsuario ?? "",
                      style: context.cusotomFontes.textExtraBold.copyWith(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor
                            : ColorsConstants.letrasColor,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  emailUsuario ?? "",
                  style: context.cusotomFontes.textRegular.copyWith(
                    color: ThemeSistema().temaSistema(context)
                        ? ColorsConstants.primaryColor
                        : ColorsConstants.letrasColor,
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  enderecoUsuario ?? "",
                  style: context.cusotomFontes.textItalic.copyWith(
                    color: ThemeSistema().temaSistema(context)
                        ? ColorsConstants.primaryColor
                        : ColorsConstants.letrasColor,
                    fontSize: 12,
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      telefoneUsuario ?? "",
                      style: context.cusotomFontes.textItalic.copyWith(
                        color: ThemeSistema().temaSistema(context)
                            ? ColorsConstants.primaryColor
                            : ColorsConstants.letrasColor,
                        fontSize: 12,
                      ),
                    ),
                    IconButton(
                      onPressed: onPressedEditar,
                      icon: Icon(
                        Icons.edit_note_sharp,
                        size: 30,
                        color: ColorsConstants.primaryColor,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 14),
      ],
    );
  }
}
