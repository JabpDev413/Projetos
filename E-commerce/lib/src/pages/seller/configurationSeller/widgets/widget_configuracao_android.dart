// ignore_for_file: deprecated_member_use

import 'dart:developer';
import 'dart:typed_data';

import 'package:ecommerce/core/router/rotas.dart';
import 'package:ecommerce/core/ui/style/custom_colors.dart';
import 'package:ecommerce/core/ui/theme/theme_sistema.dart';
import 'package:ecommerce/src/pages/seller/configurationSeller/widgets/components/custom_components.dart';
import 'package:ecommerce/src/provider/auth_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class WidgetConfiguracaoAndroid extends StatelessWidget {
  final bool isNotificacaoAtiva;
  final void Function(bool)? onChangedNotificacao;
  final bool isNotificacaoEmial;
  final void Function(bool)? onChangedNotificacaoEmail;
  final String versao;
  final void Function(String?, String?)? onTap;
  final void Function()? onTapImage;
  final String fotoAtual;
  final Uint8List? fotoSelecionada;
  const WidgetConfiguracaoAndroid({
    super.key,
    required this.isNotificacaoAtiva,
    this.onChangedNotificacao,
    required this.isNotificacaoEmial,
    this.onChangedNotificacaoEmail,
    required this.versao,
    this.onTap,
    this.onTapImage,
    this.fotoSelecionada,
    required this.fotoAtual,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CustomComponents(
              width: 600,
              height: 100,
              child: buildContentCabecalho(
                context,
                onTapImage,
                fotoSelecionada,
                fotoAtual,
              ),
            ),
            const SizedBox(height: 24),
            CustomComponents(
              width: 600,
              child: buildContentHeaders(context, [
                Text(
                  'PERFIL DA LOJA',
                  style: TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.black.withOpacity(0.5)
                        : CustomColors.backgroundColor.withOpacity(0.5),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 5),

                buildContentItem(
                  context,
                  Icons.store_outlined,
                  'Nome da Loja',
                  Provider.of<AuthProvider>(context).usuario!.nameStore,
                  null,
                  (value) {
                    onTap?.call(value, "nameStore");
                  },
                ),
                buildContentItem(
                  context,
                  Icons.location_on_outlined,
                  'Endereço',
                  Provider.of<AuthProvider>(context).usuario!.endereco,
                  null,
                  (value) {
                    onTap?.call(value, "endereco");
                  },
                ),
                buildContentItem(
                  context,
                  Icons.phone_outlined,
                  'Telefone',
                  _formatTelefone(
                    Provider.of<AuthProvider>(context).usuario!.telefone,
                  ),
                  null,
                  (value) {
                    onTap?.call(value, "telefone");
                  },
                ),
                buildContentItem(
                  context,
                  Icons.email_outlined,
                  'E-mail',
                  Provider.of<AuthProvider>(context).usuario!.email,
                  null,
                  (value) {
                    onTap?.call(value, "email");
                  },
                ),
              ]),
            ),
            const SizedBox(height: 24),
            CustomComponents(
              width: 600,
              child: buildContentHeaders(context, [
                Text(
                  "NEGÓCIO",
                  style: TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.black.withOpacity(0.5)
                        : CustomColors.backgroundColor.withOpacity(0.5),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 5),

                buildContentItem(
                  context,
                  Icons.payment_outlined,
                  'Pagamentos',
                  "Metódos de Pagamento aceitos",
                  null,
                  (p0) {
                    Navigator.of(context).pushNamed(Rotas.paymentMethodSeller);
                  },
                ),
              ]),
            ),
            const SizedBox(height: 24),
            CustomComponents(
              width: 600,
              child: buildContentHeaders(context, [
                Text(
                  "NOTIFICAÇÕES",
                  style: TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.black.withOpacity(0.5)
                        : CustomColors.backgroundColor.withOpacity(0.5),
                    fontSize: 16,
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(height: 5),

                buildContentItem(
                  context,
                  Icons.notifications_outlined,
                  'Push notificações',
                  isNotificacaoAtiva
                      ? "Desativar notificações"
                      : "Ativar notificações",
                  Transform.scale(
                    scale: 0.6,
                    child: Switch(
                      // activeColor: ColorsConstants.laranja,
                      activeColor: CustomColors.backgroundColor,
                      activeTrackColor: Colors.green,
                      value: isNotificacaoAtiva,
                      onChanged: onChangedNotificacao,
                    ),
                  ),
                  null,
                ),
                buildContentItem(
                  context,
                  Icons.email_outlined,
                  'Notificações por E-mail',
                  isNotificacaoEmial
                      ? "Desativar notificações por e-mail"
                      : "Ativar notificações por e-mail",
                  Transform.scale(
                    scale: 0.6,
                    child: Switch(
                      // activeColor: ColorsConstants.laranja,
                      activeColor: CustomColors.backgroundColor,
                      activeTrackColor: Colors.green,
                      value: isNotificacaoEmial,
                      onChanged: onChangedNotificacaoEmail,
                    ),
                  ),
                  null,
                ),
              ]),
            ),
            const SizedBox(height: 24),
            CustomComponents(
              width: 600,
              child: buildContentHeaders(context, [
                buildContentItem(
                  context,
                  Icons.logout_outlined,
                  'Sair',
                  "Sair da conta",
                  Icon(
                    Icons.arrow_circle_right_outlined,
                    color: Colors.red.withOpacity(0.8),
                  ),
                  (p0) {
                    Provider.of<AuthProvider>(
                      context,
                      listen: false,
                    ).clearAuthData();
                    Navigator.of(context).pushNamedAndRemoveUntil(
                      Rotas.login,
                      (Route<dynamic> route) => false,
                    );
                  },
                ),
              ]),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: 600,
              height:
                  20, // É NECESSÁRIO definir uma altura para que o Divider apareça
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: Divider(
                      color: !ThemeSistema().temaSistema(context)
                          ? CustomColors.black.withOpacity(0.2)
                          : CustomColors.screenColor.withOpacity(0.2),
                      thickness: 1,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ),
                  Text(
                    'Versão: $versao',
                    style: TextStyle(
                      color: !ThemeSistema().temaSistema(context)
                          ? CustomColors.black.withOpacity(0.5)
                          : CustomColors.backgroundColor.withOpacity(0.5),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Expanded(
                    child: Divider(
                      color: !ThemeSistema().temaSistema(context)
                          ? CustomColors.black.withOpacity(0.2)
                          : CustomColors.screenColor.withOpacity(0.2),
                      thickness: 1,
                      indent: 20,
                      endIndent: 20,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: 600,
              height:
                  20, // É NECESSÁRIO definir uma altura para que o Divider apareça
              child: Align(
                alignment: Alignment.center,
                child: Text(
                  'Desenvolvido por: Jabp.Dev',
                  style: TextStyle(
                    color: !ThemeSistema().temaSistema(context)
                        ? CustomColors.black.withOpacity(0.5)
                        : CustomColors.backgroundColor.withOpacity(0.5),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatTelefone(String telefone) {
    // Remove qualquer caractere que não seja número (segurança)
    String numeros = telefone.replaceAll(RegExp(r'\D'), '');

    // Se estiver vazio, retorna o original ou vazio
    if (numeros.isEmpty) return telefone;

    // Formato: (00) 00000-0000 (Celular)
    if (numeros.length == 11) {
      return '(${numeros.substring(0, 2)}) ${numeros.substring(2, 7)}-${numeros.substring(7)}';
    }
    // Formato: (00) 0000-0000 (Fixo)
    else if (numeros.length == 10) {
      return '(${numeros.substring(0, 2)}) ${numeros.substring(2, 6)}-${numeros.substring(6)}';
    }

    // Se não tiver o tamanho padrão (ex: só o "499" que apareceu no seu log),
    // retorna o que foi digitado sem quebrar o app
    return telefone;
  }
}
